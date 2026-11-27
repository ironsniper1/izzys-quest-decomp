# Prints naming coverage per segment from out\IZZY\index.tsv (falls back to functions.csv).
$idx = Join-Path $PSScriptRoot 'out\IZZY\index.tsv'
$rows = if (Test-Path $idx) { Import-Csv $idx -Delimiter "`t" } else { Import-Csv (Join-Path $PSScriptRoot 'out\IZZY\functions.csv') }
# identified = given a real name; classified = bulk-labelled library code (lib_*); unknown = FUN_*
$isUnknown = { param($n) $n -match '^(FUN_|thunk_FUN_|LAB_|SUB_)' }
$isClassified = { param($n) $n -like 'lib_*' }
"{0,-8} {1,6} {2,10} {3,10} {4,8} {5,9}" -f 'segment', 'funcs', 'identified', 'classified', 'unknown', 'ident%'
$tf = 0; $ti = 0; $tc = 0; $tu = 0; $tb = 0; $tbi = 0
foreach ($g in ($rows | Group-Object block | Sort-Object Name)) {
    $u = @($g.Group | Where-Object { & $isUnknown $_.name })
    $c = @($g.Group | Where-Object { & $isClassified $_.name })
    $i = @($g.Group | Where-Object { -not (& $isUnknown $_.name) -and -not (& $isClassified $_.name) })
    $b = ($g.Group | Measure-Object size -Sum).Sum
    $bi = ($i | Measure-Object size -Sum).Sum; if (-not $bi) { $bi = 0 }
    "{0,-8} {1,6} {2,10} {3,10} {4,8} {5,8:N1}%" -f $g.Name, $g.Count, $i.Count, $c.Count, $u.Count, (100 * $i.Count / $g.Count)
    $tf += $g.Count; $ti += $i.Count; $tc += $c.Count; $tu += $u.Count; $tb += $b; $tbi += $bi
}
"{0,-8} {1,6} {2,10} {3,10} {4,8} {5,8:N1}%   identified bytes: {6:N1}%" -f 'TOTAL', $tf, $ti, $tc, $tu, (100 * $ti / $tf), (100 * $tbi / $tb)
$game = @($rows | Where-Object { $_.block -ne 'Code1' })
$gi = @($game | Where-Object { -not (& $isUnknown $_.name) -and -not (& $isClassified $_.name) })
"game code (Code2-5): {0}/{1} functions identified ({2:N1}%)" -f $gi.Count, $game.Count, (100 * $gi.Count / [Math]::Max(1, $game.Count))
