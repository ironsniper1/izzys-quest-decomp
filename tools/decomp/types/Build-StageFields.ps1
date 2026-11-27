# Builds Stage.fields.csv = Stage.known.csv + generic fields for observed-but-unnamed offsets.
# Observed offsets come from every function that touches the Stage "initialized" flag (+0x504).
$here = $PSScriptRoot
$d = Join-Path (Split-Path $here -Parent) 'out\IZZY'
$size = @{ int16 = 2; uint16 = 2; int32 = 4; ptr32 = 4; uint8 = 1 }
$rows = New-Object System.Collections.Generic.List[object]
foreach ($r in Import-Csv (Join-Path $here 'Stage.known.csv')) {
    $rows.Add([pscustomobject]@{ off = [Convert]::ToInt32($r.offset, 16); type = $r.type; count = [int]$r.count; name = $r.name; comment = $r.comment })
}
$obs = @{}
# Offsets seen in earlier (untyped) exports are kept in Stage.observed.txt, because once functions are typed
# their raw offsets turn into field names and would no longer be found in the C text.
$obsFile = Join-Path $here 'Stage.observed.txt'
if (Test-Path $obsFile) { foreach ($l in Get-Content $obsFile) { if ($l.Trim()) { $obs[[Convert]::ToInt32($l.Trim(), 16)] = $true } } }
foreach ($f in Get-ChildItem "$d\Code*.c") {
    foreach ($p in ((Get-Content $f.FullName -Raw) -split '(?m)^// ==== ')) {
        if ($p -notmatch '\+ 0x504\)') { continue }
        foreach ($m in [regex]::Matches($p, '\+ (-?0x[0-9a-f]+)(\s*\+\s*(i|u)Var\d+|\)|\s*\+\s*param_\d \* [24])')) {
            $v = [Convert]::ToInt32($m.Groups[1].Value.Replace('0x', '').Replace('-', ''), 16)
            if ($m.Groups[1].Value.StartsWith('-')) { $v = 0x10000 - $v }
            $obs[$v] = $true
        }
    }
}
($obs.Keys | Sort-Object | ForEach-Object { '{0:x4}' -f $_ }) | Set-Content -Encoding ascii $obsFile
function Test-Covered($o) { foreach ($x in $rows) { if ($o -ge $x.off -and $o -lt $x.off + $size[$x.type] * $x.count) { return $true } }; return $false }
function Get-NextStart($o) { $n = 0x10000; foreach ($x in $rows) { if ($x.off -gt $o -and $x.off -lt $n) { $n = $x.off } }; return $n }
foreach ($o in ($obs.Keys | Sort-Object)) {
    if ($o -lt 0x100 -or $o -ge 0xac18 -or (Test-Covered $o)) { continue }     # tiny/huge offsets belong to other objects
    if (-not (($o -ge 0x2948 -and $o -lt 0x7600) -or ($o -ge 0x82a8 -and $o -lt 0xac18)) -and $o -ge 0x2948) { continue }
    $inArrays = ($o -ge 0x2948 -and $o -lt 0x7600) -or ($o -ge 0x82a8 -and $o -lt 0xac18)   # per-slot arrays start at 0x2948
    $next = Get-NextStart $o
    if ($inArrays) {
        $t = if ($obs.ContainsKey($o + 2) -and -not $obs.ContainsKey($o + 0xd0)) { 'int32' } else { 'int16' }
        $cnt = [Math]::Min(104, [Math]::Floor(($next - $o) / $size[$t]))
        if ($cnt -lt 1) { continue }
        $rows.Add([pscustomobject]@{ off = $o; type = $t; count = $cnt; name = ('{0}_{1:x4}' -f ($(if ($t -eq 'int32') { 'd' } else { 'w' })), $o); comment = 'generic per-slot array (observed)' })
    } else {
        if ($next - $o -lt 2) { continue }
        $rows.Add([pscustomobject]@{ off = $o; type = 'int16'; count = 1; name = ('f_{0:x4}' -f $o); comment = 'observed scalar' })
    }
}
$rows | Sort-Object off | ForEach-Object { [pscustomobject]@{ offset = ('0x{0:x4}' -f $_.off); type = $_.type; count = $_.count; name = $_.name; comment = $_.comment } } |
    Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $here 'Stage.fields.csv')
"Stage.fields.csv: $($rows.Count) fields"
