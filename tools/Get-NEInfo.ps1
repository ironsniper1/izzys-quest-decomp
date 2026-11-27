# Dumps the header of a 16-bit Windows NE executable: segments, imported modules, exported/resident names.
param([Parameter(Mandatory)][string]$Path)
$b = [IO.File]::ReadAllBytes($Path)
$ne = [BitConverter]::ToInt32($b, 0x3C)
if ([Text.Encoding]::ASCII.GetString($b, $ne, 2) -ne 'NE') { throw 'not an NE file' }
function U16($o) { [BitConverter]::ToUInt16($b, $ne + $o) }
$linker   = '{0}.{1}' -f $b[$ne + 2], $b[$ne + 3]
$flags    = U16 0x0C
$autoData = U16 0x0E
$csip     = [BitConverter]::ToUInt32($b, $ne + 0x14)
$sssp     = [BitConverter]::ToUInt32($b, $ne + 0x18)
$nseg     = U16 0x1C; $nmod = U16 0x1E
$segTab   = $ne + (U16 0x22); $resTab = $ne + (U16 0x24); $resNames = $ne + (U16 0x26)
$modRef   = $ne + (U16 0x28); $impNames = $ne + (U16 0x2A)
$align    = U16 0x32
$os       = $b[$ne + 0x36]
$winver   = '{0}.{1}' -f $b[$ne + 0x3F], $b[$ne + 0x3E]

"File        : $Path ($($b.Length) bytes)"
"Linker      : $linker   TargetOS: $os (2=Windows)   ExpectedWinVer: $winver"
"Flags       : 0x{0:X4}  AutoDataSeg: {1}  AlignShift: {2}" -f $flags, $autoData, $align
"Entry CS:IP : {0}:{1:X4}   SS:SP : {2}:{3:X4}" -f ($csip -shr 16), ($csip -band 0xFFFF), ($sssp -shr 16), ($sssp -band 0xFFFF)
""
"Segments ($nseg):"
for ($i = 0; $i -lt $nseg; $i++) {
    $s = $segTab + 8 * $i
    $sec = [BitConverter]::ToUInt16($b, $s); $len = [BitConverter]::ToUInt16($b, $s + 2)
    $fl = [BitConverter]::ToUInt16($b, $s + 4); $min = [BitConverter]::ToUInt16($b, $s + 6)
    $kind = if ($fl -band 1) { 'DATA' } else { 'CODE' }
    $rel = if ($fl -band 0x100) { 'reloc' } else { '' }
    "  {0,3} {1} fileOff=0x{2:X6} len=0x{3:X4} min=0x{4:X4} flags=0x{5:X4} {6}" -f ($i + 1), $kind, ([int64]$sec -shl $align), $len, $min, $fl, $rel
}
""
"Imported modules ($nmod):"
for ($i = 0; $i -lt $nmod; $i++) {
    $o = $impNames + [BitConverter]::ToUInt16($b, $modRef + 2 * $i)
    "  " + [Text.Encoding]::ASCII.GetString($b, $o + 1, $b[$o])
}
""
"Resident names:"
$o = $resNames
while ($b[$o] -ne 0) { $l = $b[$o]; "  {0} @{1}" -f [Text.Encoding]::ASCII.GetString($b, $o + 1, $l), [BitConverter]::ToUInt16($b, $o + 1 + $l); $o += $l + 3 }
