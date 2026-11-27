# Source-reconstruction coverage: which IZZY.EXE game functions (segments 2-5) are reconstructed in ..\src.
# A function counts as reconstructed when a source file names its address in an "orig: SSSS:OOOO" comment,
# or when tools\decomp\coverage.manual.csv marks it (status = done | platform | dead) with a reason:
#   platform = Win16/GDI/MCI plumbing replaced by the port layer; dead = unreachable/unused in the shipped game.
param([switch]$List, [string]$Area)
$root = Split-Path (Split-Path $PSScriptRoot -Parent) -Parent   # the repository: tools\decomp -> ..\..
$idx = Import-Csv (Join-Path $PSScriptRoot 'out\IZZY\index.tsv') -Delimiter "`t" | Where-Object { $_.block -ne 'Code1' }
$names = @{}; foreach ($n in (Import-Csv (Join-Path $PSScriptRoot 'names.csv'))) { $names[$n.address.Trim()] = $n.area }
$done = @{}
foreach ($f in Get-ChildItem (Join-Path $root 'src') -Recurse -Include *.c, *.h) {
    foreach ($m in [regex]::Matches((Get-Content $f.FullName -Raw), 'orig:((?:(?!\*/)[\s\S])*)')) {
        foreach ($a in [regex]::Matches($m.Groups[1].Value, '\b[0-9a-f]{4}:[0-9a-f]{4}\b')) { $done[$a.Value.ToLower()] = 'done' }
    }
}
$manual = Join-Path $PSScriptRoot 'coverage.manual.csv'
if (Test-Path $manual) { foreach ($r in Import-Csv $manual) { $done[$r.address.Trim().ToLower()] = $r.status } }
$rows = foreach ($f in $idx) {
    $st = $done[$f.address.ToLower()]; if (-not $st) { $st = 'todo' }
    [pscustomobject]@{ address = $f.address; name = $f.name; size = [int]$f.size; area = $(if ($names[$f.address]) { $names[$f.address] } else { '?' }); status = $st }
}
if ($Area) { $rows = $rows | Where-Object area -eq $Area }
$tot = ($rows | Measure-Object size -Sum).Sum
"{0,-10} {1,6} {2,9}" -f 'status', 'funcs', 'bytes%'
foreach ($g in ($rows | Group-Object status | Sort-Object Name)) {
    "{0,-10} {1,6} {2,8:N1}%" -f $g.Name, $g.Count, (100 * ($g.Group | Measure-Object size -Sum).Sum / $tot)
}
"--- by area (todo bytes):"
$rows | Where-Object status -eq 'todo' | Group-Object area | Sort-Object { -($_.Group | Measure-Object size -Sum).Sum } |
    ForEach-Object { "{0,-8} {1,4} funcs {2,7:N0} bytes" -f $_.Name, $_.Count, ($_.Group | Measure-Object size -Sum).Sum }
if ($List) { $rows | Where-Object status -eq 'todo' | Sort-Object area, address | ForEach-Object { "{0} {1,-34} {2,6} {3}" -f $_.address, $_.name, $_.size, $_.area } }

