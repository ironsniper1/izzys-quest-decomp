# Collects field offsets (and access widths) used on a function's first parameter, across functions whose
# names match -Match. Handles the decompiler's aliases: "iVarN = (int)param_1;" / "puVarN = (T *)param_1;".
# Output: offset, width (from the cast), hit count, example function.  Use it to draft <Type>.known.csv.
param([Parameter(Mandatory)][string]$Match, [string]$Param = 'param_1|this|stage', [int]$MinHits = 1, [switch]$Csv)
$d = Join-Path (Split-Path $PSScriptRoot -Parent) 'out\IZZY'
$width = @{ 'char' = 1; 'byte' = 1; 'undefined1' = 1; 'bool' = 1; 'int' = 2; 'uint' = 2; 'short' = 2; 'ushort' = 2;
            'undefined2' = 2; 'long' = 4; 'ulong' = 4; 'undefined4' = 4; 'code' = 4 }
$res = @{}
foreach ($f in Get-ChildItem "$d\Code*.c") {
    foreach ($p in ((Get-Content $f.FullName -Raw) -split '(?m)^// ==== ')) {
        if ($p -notmatch '^(\w{4}:\w{4})\s+(\S+)') { continue }
        $fname = $matches[2]
        if ($fname -notmatch $Match) { continue }
        $bases = @($Param -split '\|')
        foreach ($m in [regex]::Matches($p, "(\w+) = \([^)]*\)\(?($Param)\)?;")) { $bases += $m.Groups[1].Value }
        $alt = ($bases | Sort-Object -Unique | ForEach-Object { [regex]::Escape($_) }) -join '|'
        $rx = "\*\((?<t>\w+) \*\)\(\(?(?:\(int\))?\(?(?:$alt)\)? \+ (?<o>0x[0-9a-f]+)\)"
        foreach ($m in [regex]::Matches($p, $rx)) {
            $o = [Convert]::ToInt32($m.Groups['o'].Value, 16)
            $w = $width[$m.Groups['t'].Value]; if (-not $w) { $w = 0 }
            $k = "$o"
            if (-not $res[$k]) { $res[$k] = [pscustomobject]@{ off = $o; widths = @{}; hits = 0; example = $fname } }
            $res[$k].hits++; $res[$k].widths[$w] = $true
        }
    }
}
$rows = $res.Values | Where-Object { $_.hits -ge $MinHits } | Sort-Object off
if ($Csv) {
    $rows | ForEach-Object { [pscustomobject]@{ offset = ('0x{0:x4}' -f $_.off); widths = (($_.widths.Keys | Sort-Object) -join '/'); hits = $_.hits; example = $_.example } }
} else {
    $rows | ForEach-Object { '{0:x4} w={1,-5} n={2,3} {3}' -f $_.off, (($_.widths.Keys | Sort-Object) -join '/'), $_.hits, $_.example }
}
