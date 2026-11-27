# Post-processes exported C (out\IZZY\Code*.c): Ghidra shows 16-bit wrapped displacements into Stage
# (fields >= 0x8000, e.g. -0x6b78 == +0x9488) as negative indices into a low array, like
#     ((Stage *)stage)->dirtyRect[param_2 + -0x37e0]
# This computes the real byte offset (mod 64K), finds the true field in Stage.fields.csv and rewrites to
#     ((Stage *)stage)->seq[param_2] /*wrap*/
param([string]$Dir = (Join-Path (Split-Path $PSScriptRoot -Parent) 'out\IZZY'))
$size = @{ int16 = 2; uint16 = 2; int32 = 4; ptr32 = 4; uint8 = 1 }
$fields = Import-Csv (Join-Path $PSScriptRoot 'Stage.fields.csv') | ForEach-Object {
    [pscustomobject]@{ off = [Convert]::ToInt32($_.offset, 16); esz = $size[$_.type]; count = [int]$_.count; name = $_.name }
}
$byName = @{}; foreach ($f in $fields) { $byName[$f.name] = $f }
function Find-Field([int]$off) {
    foreach ($f in $fields) { if ($off -ge $f.off -and $off -lt $f.off + $f.esz * $f.count) { return $f } }
    return $null
}
$total = 0; $failed = 0
# Unresolved accesses that land in the per-slot array regions are recorded so Build-StageFields.ps1 can
# create generic arrays for them on the next run (self-extending field list).
$learn = New-Object System.Collections.Generic.HashSet[int]
function Note-Unresolved([int]$base, [int]$stride) {
    if (($base -ge 0x82a8 -and $base -lt 0xac18) -or ($base -ge 0x2948 -and $base -lt 0x7600)) {
        [void]$script:learn.Add($base); if ($stride -eq 4) { [void]$script:learn.Add($base + 2) }
    }
}
# ->name[ IDX + -0xK ]   where IDX is "param_2", "iVar3", "param_2 * 2" ...
$rx = [regex]'->(?<f>\w+)\[(?<idx>[A-Za-z_]\w*)(?:\s*\*\s*(?<mul>\d+))?\s*\+\s*-0x(?<k>[0-9a-f]+)\]'
foreach ($file in Get-ChildItem (Join-Path $Dir 'Code*.c')) {
    $text = [IO.File]::ReadAllText($file.FullName)
    $new = $rx.Replace($text, {
        param($m)
        $lf = $byName[$m.Groups['f'].Value]
        if (-not $lf) { return $m.Value }
        $mul = if ($m.Groups['mul'].Success) { [int]$m.Groups['mul'].Value } else { 1 }
        $k = [Convert]::ToInt32($m.Groups['k'].Value, 16)
        $base = ($lf.off - $lf.esz * $k) % 0x10000; if ($base -lt 0) { $base += 0x10000 }
        $stride = $lf.esz * $mul
        $rf = Find-Field $base
        if (-not $rf -or $rf.esz -ne $stride -or $rf.count -lt 2) { $script:failed++; Note-Unresolved $base $stride; return $m.Value }
        $within = ($base - $rf.off) % $rf.esz
        $adj = [Math]::Floor(($base - $rf.off) / $rf.esz)
        $idx = $m.Groups['idx'].Value + $(if ($adj -ne 0) { " + $adj" } else { '' })
        $script:total++
        if ($within -eq 0) { return ("->$($rf.name)[$idx] /*wrap 0x{0:x4}*/" -f $base) }
        # access into the middle of a wider element (e.g. high word of an int32 entry)
        return ("->$($rf.name)[$idx] /*wrap 0x{0:x4}: +{1} bytes into element, i.e. HIWORD16*/" -f $base, $within)
    })
    # address-of form:  ->name + IDX + -0xK   (pointer arithmetic on an array field)
    $rx2 = [regex]'->(?<f>\w+) \+ (?<idx>[A-Za-z_]\w*)(?:\s*\*\s*(?<mul>\d+))? \+ -0x(?<k>[0-9a-f]+)\b'
    $new = $rx2.Replace($new, {
        param($m)
        $lf = $byName[$m.Groups['f'].Value]
        if (-not $lf) { return $m.Value }
        $mul = if ($m.Groups['mul'].Success) { [int]$m.Groups['mul'].Value } else { 1 }
        $k = [Convert]::ToInt32($m.Groups['k'].Value, 16)
        $base = ($lf.off - $lf.esz * $k) % 0x10000; if ($base -lt 0) { $base += 0x10000 }
        $rf = Find-Field $base
        if (-not $rf -or $rf.esz -ne $lf.esz * $mul -or $rf.count -lt 2 -or (($base - $rf.off) % $rf.esz) -ne 0) { $script:failed++; Note-Unresolved $base ($lf.esz * $mul); return $m.Value }
        $script:total++
        $adj = ($base - $rf.off) / $rf.esz
        $idx = $m.Groups['idx'].Value + $(if ($adj -ne 0) { " + $adj" } else { '' })
        return ("->{0} + {1} /*wrap 0x{2:x4}: &{0}[{1}]*/" -f $rf.name, $idx, $base)
    })
    if ($new -ne $text) { [IO.File]::WriteAllText($file.FullName, $new) }
}
if ($learn.Count -gt 0) {
    $obsFile = Join-Path $PSScriptRoot 'Stage.observed.txt'
    $have = @{}; foreach ($l in Get-Content $obsFile) { if ($l.Trim()) { $have[$l.Trim()] = $true } }
    $newOffs = @($learn | ForEach-Object { '{0:x4}' -f $_ } | Where-Object { -not $have.ContainsKey($_) })
    if ($newOffs.Count) { Add-Content -Encoding ascii $obsFile $newOffs }
    "Fix-WrappedFields: learned $($newOffs.Count) new Stage array offsets (rebuild Stage fields to use them)"
}
"Fix-WrappedFields: rewrote $total wrapped accesses ($failed left unresolved)"
