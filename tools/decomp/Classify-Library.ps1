# Bulk-classifies still-unnamed functions in the library segment (Code1 = MSVC CRT + iostreams + SmartHeap + x87)
# by evidence, and appends them to names.csv as lib_<cat>_<addr>. These are "classified", not "identified":
# the progress report counts them separately. Re-running is safe (only unnamed addresses are added).
param([string]$Block = 'Code1', [switch]$WhatIf)
$names = Join-Path $PSScriptRoot 'names.csv'
$named = @(Import-Csv $names | ForEach-Object { $_.address.Trim() })
$idx = Import-Csv (Join-Path $PSScriptRoot 'out\IZZY\index.tsv') -Delimiter "`t" | Where-Object { $_.block -eq $Block -and $named -notcontains $_.address }
# per-function asm text
$asm = @{}; $cur = $null; $sb = $null
foreach ($l in [IO.File]::ReadLines((Join-Path $PSScriptRoot "out\IZZY\$Block.asm"))) {
    if ($l -match '^; ==== (\S+)') { if ($cur) { $asm[$cur] = $sb.ToString() }; $cur = $matches[1]; $sb = New-Object Text.StringBuilder; continue }
    if ($cur) { [void]$sb.AppendLine($l) }
}
if ($cur) { $asm[$cur] = $sb.ToString() }
$rows = foreach ($f in $idx) {
    $a = $asm[$f.name]; if (-not $a) { $a = '' }
    $cat = 'crt'; $why = 'no specific evidence'
    if ($a -match '0x1a[0-9a-f]{2}\b' -and $a -match '0x1020\b' -or $f.callees -match '(ios|istream|ostream|filebuf|streambuf)_') { $cat = 'ios'; $why = 'iostream vtables/calls' }
    elseif ($a -match '\b(FLD|FST|FSTP|FILD|FISTP|FMUL|FADD|FDIV|FSUB|FCOM|FLDCW|FSTSW|FCLEX|FWAIT)\b') { $cat = 'fp'; $why = 'x87 instructions' }
    elseif ($a -match '0xcad0\b' -or $f.apis -match 'GLOBAL(ALLOC|REALLOC|PAGELOCK|PAGEUNLOCK|DOSALLOC)' -or $f.callees -match 'shi_') { $cat = 'shi'; $why = 'SmartHeap signature/Global memory APIs' }
    elseif ($f.apis -match 'DOS3CALL' -or $a -match 'INT 0x21') { $cat = 'dos'; $why = 'DOS calls' }
    [pscustomobject]@{ address = $f.address; name = ('lib_{0}_{1}' -f $cat, ($f.address -replace ':', '_')); area = 'lib'; comment = "classified: $why" }
}
$rows | Group-Object { $_.name.Split('_')[1] } | ForEach-Object { '{0,-5} {1}' -f $_.Name, $_.Count }
if (-not $WhatIf -and $rows) {
    $lines = $rows | ForEach-Object { '{0},{1},{2},{3}' -f $_.address, $_.name, $_.area, $_.comment }
    [IO.File]::AppendAllText($names, (($lines -join "`r`n") + "`r`n"), (New-Object Text.UTF8Encoding $false))
    "appended $($rows.Count) classified names"
}
