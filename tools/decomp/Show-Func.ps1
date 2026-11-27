# Prints the decompiled body of one or more functions (by address like 1000:83a4 or by name), without local declarations.
[CmdletBinding(PositionalBinding = $false)]
param([Parameter(Mandatory, ValueFromRemainingArguments)][string[]]$Func, [int]$MaxLines = 80, [string]$Exe = 'IZZY', [switch]$Asm)
$dir = Join-Path $PSScriptRoot "out\$Exe"
if ($Asm) {
    foreach ($k in $Func) {
        $seg = @{ '1000' = 'Code1'; '1008' = 'Code2'; '1010' = 'Code3'; '1018' = 'Code4'; '1020' = 'Code5' }[$k.Substring(0, 4)]
        $lines = Get-Content (Join-Path $dir "$seg.asm")
        $i = [array]::FindIndex($lines, [Predicate[string]] { param($l) $l.StartsWith($k + ' ') })
        if ($i -lt 0) { "; $k not found"; continue }
        $j = $i - 1; while ($j -ge 0 -and $lines[$j] -notmatch '^; ====') { $j-- }
        $out = @(); if ($j -ge 0) { $out += $lines[$j] }
        for ($m = $i; $m -lt $lines.Count -and $out.Count -lt $MaxLines; $m++) {
            if ($m -gt $i -and $lines[$m] -match '^; ====') { break }
            if ($lines[$m] -ne '') { $out += $lines[$m] }
        }
        $out -join "`n"
    }
    return
}
if (-not $script:FuncCache) {
    $script:FuncCache = @{}
    foreach ($f in Get-ChildItem "$dir\*.c") {
        foreach ($p in ((Get-Content $f.FullName -Raw) -split '(?m)^// ==== ')) {
            if ($p -match '^(\w{4}:\w{4})\s+(\S+)') { $script:FuncCache[$matches[1]] = $p; $script:FuncCache[$matches[2]] = $p }
        }
    }
}
foreach ($k in $Func) {
    $p = $script:FuncCache[$k]
    if (-not $p) { "// $k not found"; continue }
    $lines = $p -split "`n" | Where-Object { $_ -notmatch '^\s+(undefined\S*|u?int\d*|u?long|byte|char|bool|short|uint3) \*?[A-Za-z_0-9\[\]]+;\s*$' -and $_.Trim() -ne '' }
    "// ==== " + (($lines | Select-Object -First $MaxLines) -join "`n")
    if ($lines.Count -gt $MaxLines) { "    // ... $($lines.Count - $MaxLines) more lines" }
}
