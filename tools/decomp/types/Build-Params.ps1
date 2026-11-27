# Builds params.csv: which function parameters get which struct pointer type.
# A function's param_1 is typed Stage* when it touches Stage.initialized (+0x504) or >= 3 distinct named Stage fields.
# Manual overrides in params.manual.csv (address,paramIndex,typeName,paramName) are appended last.
$here = $PSScriptRoot
$d = Join-Path (Split-Path $here -Parent) 'out\IZZY'
$sig = @()
foreach ($r in Import-Csv (Join-Path $here 'Stage.known.csv')) {
    $o = [Convert]::ToInt32($r.offset, 16)
    if ($o -lt 0x430) { continue }
    $sig += $(if ($o -ge 0x8000) { '-0x{0:x}' -f (0x10000 - $o) } else { '0x{0:x}' -f $o })
}
$rows = New-Object System.Collections.Generic.List[object]
$exFile = Join-Path $here 'params.exclude.txt'
$exclude = @{}; if (Test-Path $exFile) { foreach ($l in Get-Content $exFile) { if ($l.Trim()) { $exclude[$l.Trim()] = $true } } }
foreach ($f in Get-ChildItem "$d\Code*.c") {
    foreach ($p in ((Get-Content $f.FullName -Raw) -split '(?m)^// ==== ')) {
        if ($p -notmatch '^(\w{4}:\w{4})') { continue }
        $a = $matches[1]
        $header = ($p -split "`n" | Where-Object { $_ -match '^(?!/\*)\S.*\(' } | Select-Object -First 1)
        if (-not $header -or $header -notmatch '\(\s*(undefined4\s+|int\s+|uint\s+|long\s+|Stage\s*\*\s*)(param_1|stage)\b') { continue }
        # Exclude functions whose typed output shows wrapped (>= 0x8000) fields as negative indices into a low array:
        # Ghidra does not wrap 16-bit displacements, so those accesses must stay raw offsets.
        # Wrapped (>= 0x8000) accesses are repaired after export by Fix-WrappedFields.ps1, so artifacts no longer exclude.
        # params.exclude.txt can still list functions to force untyped by hand.
        if ($exclude.ContainsKey($a)) {
            $rows.Add([pscustomobject]@{ address = $a; paramIndex = 0; typeName = 'undefined4'; paramName = 'stage' })   # reset
            continue
        }
        $hits = @($sig | Where-Object { $p -match ('\+ ' + [regex]::Escape($_) + '\b') }).Count
        if ($header -match '\(\s*Stage\s*\*' -or $p -match '\+ 0x504\)' -or $p -match 'initialized' -or $hits -ge 3) {
            $rows.Add([pscustomobject]@{ address = $a; paramIndex = 0; typeName = 'Stage'; paramName = 'stage' })
        }
    }
}
# Name-prefix rules (param_rules.csv): methods of String/Code/VetVM/TakePlayer get their 'this' typed.
$rules = Join-Path $here 'param_rules.csv'
if (Test-Path $rules) {
    $ruleList = @(Import-Csv $rules)
    $typed = @{}; foreach ($x in $rows) { $typed[$x.address] = $true }
    foreach ($f in Get-ChildItem "$d\Code*.c") {
        foreach ($p in ((Get-Content $f.FullName -Raw) -split '(?m)^// ==== ')) {
            if ($p -notmatch '^(\w{4}:\w{4})\s+(\S+)') { continue }
            $a = $matches[1]; $fname = $matches[2]
            if ($typed.ContainsKey($a) -or $exclude.ContainsKey($a)) { continue }
            $rule = $ruleList | Where-Object { $fname.StartsWith($_.prefix) } | Select-Object -First 1
            if (-not $rule) { continue }
            $header = ($p -split "`n" | Where-Object { $_ -match '^(?!/\*)\S.*\(' } | Select-Object -First 1)
            if (-not $header -or $header -notmatch '\(\s*(undefined4\s+|int\s+|uint\s+|long\s+|undefined2\s*\*\s*|\w+\s*\*\s*)(param_1|this)\b') { continue }
            if ($header -match '\(\s*Stage\s*\*') { continue }
            $rows.Add([pscustomobject]@{ address = $a; paramIndex = 0; typeName = $rule.typeName; paramName = 'this' })
        }
    }
}
# Rename-only rows: a parameter range-checked against 0x67 (104 animation slots) is a slot index.
foreach ($f in Get-ChildItem "$d\Code*.c") {
    foreach ($p in ((Get-Content $f.FullName -Raw) -split '(?m)^// ==== ')) {
        if ($p -notmatch '^(\w{4}:\w{4})\s+(\S+)') { continue }
        $a = $matches[1]
        $header = ($p -split "`n" | Where-Object { $_ -match '^(?!/\*)\S.*\(' } | Select-Object -First 1)
        if (-not $header) { continue }
        $plist = [regex]::Matches($header, '(\w+)\s*[,)]') | ForEach-Object { $_.Groups[1].Value }
        foreach ($m in [regex]::Matches($p, '0x67 < \(?(?:int\))?(param_(\d+))\b|\b(param_(\d+)) < 0x68\b')) {
            $pn = if ($m.Groups[1].Success) { $m.Groups[1].Value } else { $m.Groups[3].Value }
            $idx = [array]::IndexOf(@($plist), $pn)
            if ($idx -ge 1) { $rows.Add([pscustomobject]@{ address = $a; paramIndex = $idx; typeName = 'keep'; paramName = 'slot' }); break }
        }
    }
}
$manual = Join-Path $here 'params.manual.csv'
if (Test-Path $manual) { foreach ($m in Import-Csv $manual) { $rows.Add($m) } }
$rows | Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $here 'params.csv')
"params.csv: $($rows.Count) entries"
