# Generic struct builder: <Type>.fields.csv = <Type>.known.csv + generic fields for offsets observed (via
# Collect-Offsets.ps1) in the methods whose names match -Match. Observed offsets persist in <Type>.observed.csv.
# (Stage has its own builder because of its per-slot arrays and 64K wrap.)
param([Parameter(Mandatory)][string]$Type, [Parameter(Mandatory)][string]$Match, [int]$MaxSize = 0x8000)
$here = $PSScriptRoot
$size = @{ int16 = 2; uint16 = 2; int32 = 4; ptr32 = 4; uint8 = 1 }
function Get-Size($t) { if ($t -like 'ptr:*') { 4 } else { $size[$t] } }
$rows = New-Object System.Collections.Generic.List[object]
foreach ($r in Import-Csv (Join-Path $here "$Type.known.csv")) {
    $rows.Add([pscustomobject]@{ off = [Convert]::ToInt32($r.offset, 16); type = $r.type; count = [int]$r.count; name = $r.name; comment = $r.comment })
}
$obsFile = Join-Path $here "$Type.observed.csv"
$obs = @{}
if (Test-Path $obsFile) { foreach ($o in Import-Csv $obsFile) { $obs[[int]$o.off] = [int]$o.width } }
foreach ($o in (& (Join-Path $here 'Collect-Offsets.ps1') -Match $Match -Csv)) {
    $off = [Convert]::ToInt32($o.offset, 16)
    $w = ($o.widths -split '/' | ForEach-Object { [int]$_ } | Measure-Object -Maximum).Maximum
    if (-not $obs.ContainsKey($off) -or $obs[$off] -lt $w) { $obs[$off] = $w }
}
$obs.GetEnumerator() | ForEach-Object { [pscustomobject]@{ off = $_.Key; width = $_.Value } } | Sort-Object off |
    Export-Csv -NoTypeInformation -Encoding UTF8 $obsFile
function Test-Covered($o, $len) {
    foreach ($x in $rows) { $e = $x.off + (Get-Size $x.type) * $x.count; if ($o -lt $e -and $o + $len -gt $x.off) { return $true } }
    return $false
}
foreach ($o in ($obs.Keys | Sort-Object)) {
    if ($o -ge $MaxSize) { continue }
    $w = $obs[$o]; if ($w -le 0) { $w = 2 }
    $t = @{ 1 = 'uint8'; 2 = 'int16'; 4 = 'int32' }[$w]; if (-not $t) { $t = 'int16'; $w = 2 }
    if (Test-Covered $o $w) { continue }
    $rows.Add([pscustomobject]@{ off = $o; type = $t; count = 1; name = ('f_{0:x4}' -f $o); comment = 'observed' })
}
$rows | Sort-Object off | ForEach-Object { [pscustomobject]@{ offset = ('0x{0:x4}' -f $_.off); type = $_.type; count = $_.count; name = $_.name; comment = $_.comment } } |
    Export-Csv -NoTypeInformation -Encoding UTF8 (Join-Path $here "$Type.fields.csv")
"$Type.fields.csv: $($rows.Count) fields"
