# Extracts IZZYCD1.DAT (Izzy's Quest for Olympic Gold, 1995) into per-group folders.
#
# Format (reverse engineered):
#   IZZY.DIR  : repeated { char name[] NUL; u8 onDisc; u32 groupOffset }   (".tke" group names)
#   IZZYCD1.DAT: sequence of groups, each 0x800-aligned.
#     group header: repeated 24-byte entries { char name[16]; u32 size; u32 offset } until name == ""
#     offsets are relative to the group start; file data is 0x800-aligned.
#
# Groups are found by walking the DAT sequentially; IZZY.DIR is used only to name them.
param(
    [string]$Source = $env:IZZY_GAME,                                                 # your game folder (IZZY.DIR, IZZYCD1.DAT)
    [string]$Out    = (Join-Path (Split-Path $PSScriptRoot -Parent) 'build\extracted\IZZYCD1')
)
$ErrorActionPreference = 'Stop'
if (-not $Source -or -not (Test-Path (Join-Path $Source 'IZZY.DIR'))) { throw 'Give your game folder: -Source <folder with IZZY.DIR and IZZYCD1.DAT>, or set IZZY_GAME.' }

# --- names from IZZY.DIR ---
$dirBytes = [IO.File]::ReadAllBytes((Join-Path $Source 'IZZY.DIR'))
$names = @{}
$dirText = [Text.Encoding]::ASCII.GetString($dirBytes)
foreach ($m in [regex]::Matches($dirText, '([A-Za-z0-9_]+\.tke)\x00')) {
    $e = $m.Index + $m.Length
    if ($e + 5 -gt $dirBytes.Length) { continue }
    $flag = $dirBytes[$e]
    $off  = [BitConverter]::ToUInt32($dirBytes, $e + 1)
    if ($flag -eq 1 -and -not $names.ContainsKey([int64]$off)) { $names[[int64]$off] = $m.Groups[1].Value }
}
if (-not $names.ContainsKey([int64]0)) { $names[[int64]0] = 'credits.tke' }

# --- walk DAT ---
$fs = [IO.File]::OpenRead((Join-Path $Source 'IZZYCD1.DAT'))
$len = $fs.Length
$g = [int64]0
$manifest = New-Object System.Collections.Generic.List[object]
$entry = New-Object byte[] 24
$gi = 0
try {
    while ($g -lt $len) {
        [void]$fs.Seek($g, 'Begin')
        $files = @()
        while ($true) {
            if ($fs.Read($entry, 0, 24) -ne 24) { break }
            if ($entry[0] -eq 0) { break }
            $n = [Text.Encoding]::ASCII.GetString($entry, 0, 16).Split([char]0)[0]
            $files += [pscustomobject]@{ Name = $n; Size = [BitConverter]::ToUInt32($entry, 16); Offset = [BitConverter]::ToUInt32($entry, 20) }
        }
        if ($files.Count -eq 0) { break }
        $gname = if ($names.ContainsKey($g)) { [IO.Path]::GetFileNameWithoutExtension($names[$g]) } else { 'group_{0:X8}' -f $g }
        $gdir = Join-Path $Out $gname
        New-Item -ItemType Directory -Force $gdir | Out-Null
        $end = $g
        foreach ($f in $files) {
            $buf = New-Object byte[] $f.Size
            [void]$fs.Seek($g + $f.Offset, 'Begin')
            $read = 0
            while ($read -lt $f.Size) { $r = $fs.Read($buf, $read, $f.Size - $read); if ($r -le 0) { throw "short read $gname/$($f.Name)" }; $read += $r }
            [IO.File]::WriteAllBytes((Join-Path $gdir $f.Name), $buf)
            $manifest.Add([pscustomobject]@{ Group = $gname; GroupOffset = ('0x{0:X}' -f $g); File = $f.Name; Size = $f.Size; Offset = ('0x{0:X}' -f $f.Offset) })
            $e = $g + $f.Offset + $f.Size
            if ($e -gt $end) { $end = $e }
        }
        $gi++
        $g = [int64]([Math]::Ceiling($end / 0x800) * 0x800)
    }
} finally { $fs.Close() }

$manifest | Export-Csv -NoTypeInformation (Join-Path $Out 'manifest.csv')
"groups=$gi files=$($manifest.Count) stoppedAt=0x{0:X} datLen=0x{1:X}" -f $g, $len
