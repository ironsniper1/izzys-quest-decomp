# Upserts rows into names.csv: each input line is "address,name,area,comment" (comment optional).
# Existing rows with the same address are replaced (keeps one row per address).
param([Parameter(Mandatory)][string]$Rows)
$path = Join-Path $PSScriptRoot 'names.csv'
$cur = [ordered]@{}
foreach ($r in (Import-Csv $path)) { $cur[$r.address.Trim()] = $r }
$n = 0
foreach ($line in ($Rows -split "`r?`n" | Where-Object { $_.Trim() -ne '' })) {
    $f = $line.Split(',', 4)
    $o = [pscustomobject]@{ address = $f[0].Trim(); name = $f[1].Trim(); area = $(if ($f.Count -gt 2) { $f[2].Trim() } else { '' }); comment = $(if ($f.Count -gt 3) { $f[3].Trim() } else { '' }) }
    $cur[$o.address] = $o; $n++
}
$cur.Values | Export-Csv -NoTypeInformation -Encoding UTF8 $path
"upserted $n rows; names.csv now has $($cur.Count) rows"
