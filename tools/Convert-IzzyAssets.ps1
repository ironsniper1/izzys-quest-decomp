# Converts extracted IZZYCD1 assets into viewable formats:
#   .ANI  -> <name>\cel_NNN.png + anim.json  (palette taken from the group's first 8-bit BMP)
#   .WAV  -> RIFF .wav (raw 8-bit 22050 Hz mono in the original)
#   NAME.000..NNN -> NAME.wav (streamed MONO/STER 8-bit audio)
#   .DEF  -> .take.txt (TAKE bytecode listing) + _scene.png (background + initial sprites; STATE variables assumed 0)
#   .BMP  -> copied as-is (already standard)
param(
    [string]$In  = (Join-Path (Split-Path $PSScriptRoot -Parent) 'build\extracted\IZZYCD1'),
    [string]$Out = (Join-Path (Split-Path $PSScriptRoot -Parent) 'build\converted'),
    [string[]]$Group = @(),          # limit to these group names
    [int]$Rate = 22050,
    [switch]$EffectsAsShadow         # draw 0xF6-0xFE effect pixels as translucent black instead of palette colours
)
$ErrorActionPreference = 'Stop'
if (-not ('IzzyConvert' -as [type])) {
    Add-Type -Path (Join-Path $PSScriptRoot 'IzzyConvert.cs') -ReferencedAssemblies System.Drawing
}
# Fallback palette for groups without a BMP: the most common BMP palette in the game (shared by ~99% of scenes).
$counts = @{}; $sample = @{}
foreach ($bmp in (Get-ChildItem $In -Recurse -Filter *.BMP)) {
    $b = [IO.File]::ReadAllBytes($bmp.FullName)
    if ($b.Length -gt 1078 -and [BitConverter]::ToUInt16($b, 28) -eq 8) {
        $k = [Convert]::ToBase64String($b, 54, 1024); $counts[$k]++; if (-not $sample[$k]) { $sample[$k] = $bmp.FullName }
    }
}
$common = ($counts.GetEnumerator() | Sort-Object Value -Descending | Select-Object -First 1)
$gray = if ($common) { [IzzyConvert]::LoadBmpPalette($sample[$common.Key]) } else { [System.Drawing.Color[]](0..255 | % { [System.Drawing.Color]::FromArgb(255, $_, $_, $_) }) }
$dirs = Get-ChildItem $In -Directory | ? { $Group.Count -eq 0 -or $Group -contains $_.Name }
$log = New-Object System.Collections.Generic.List[string]
$n = 0
foreach ($g in $dirs) {
    $n++
    Write-Progress -Activity 'Converting' -Status $g.Name -PercentComplete (100 * $n / $dirs.Count)
    $od = Join-Path $Out $g.Name
    New-Item -ItemType Directory -Force $od | Out-Null
    $files = Get-ChildItem $g.FullName -File
    $pal = $null
    foreach ($bmp in ($files | ? Extension -eq '.BMP')) {
        $pal = [IzzyConvert]::LoadBmpPalette($bmp.FullName)
        if ($pal) { break }
    }
    if (-not $pal) { $pal = $gray; $log.Add("$($g.Name): no 8-bit BMP, using shared game palette") }

    foreach ($f in $files) {
        $ext = $f.Extension.ToUpper()
        $base = [IO.Path]::GetFileNameWithoutExtension($f.Name)
        try {
            switch -Regex ($ext) {
                '^\.ANI$' { $r = [IzzyConvert]::ConvertAni($f.FullName, (Join-Path $od $base), $pal, [bool]$EffectsAsShadow); $log.Add("$($g.Name)\$($f.Name): $r") }
                '^\.WAV$' { [IzzyConvert]::ConvertRawWav($f.FullName, (Join-Path $od "$base.wav"), $Rate) }
                '^\.DEF$' {
                    [IO.File]::WriteAllText((Join-Path $od "$base.take.txt"), [IzzyConvert]::DisassembleTake($f.FullName))
                    $r = [IzzyConvert]::RenderScene($g.FullName, $f.FullName, (Join-Path $od '_scene.png'))
                    $log.Add("$($g.Name) scene preview: $r")
                }
                '^\.BMP$' { Copy-Item $f.FullName (Join-Path $od $f.Name) -Force }
                '^\.000$' {
                    $parts = $files | ? { $_.Name -match ('^' + [regex]::Escape($base) + '\.\d{3}$') } | Sort-Object Name | % FullName
                    $r = [IzzyConvert]::ConvertStream([string[]]$parts, (Join-Path $od "$base.wav"), $Rate)
                    $log.Add("$($g.Name)\$base stream: $r")
                }
            }
        } catch { $log.Add("$($g.Name)\$($f.Name): ERROR $($_.Exception.Message)") }
    }
}
Write-Progress -Activity 'Converting' -Completed

# Game logic script: IZZY.VET (compiled node network) -> converted\_vet\IZZY.vet.txt
$vet = Join-Path (Split-Path $In -Parent | Split-Path -Parent) 'IZZY.VET'
if (Test-Path $vet) {
    New-Item -ItemType Directory -Force (Join-Path $Out '_vet') | Out-Null
    $vn = 0; $vb = 0
    [IO.File]::WriteAllText((Join-Path $Out '_vet\IZZY.vet.txt'), [IzzyConvert]::DumpVet($vet, [ref]$vn, [ref]$vb))
    $log.Add("IZZY.VET: $vn nodes, $vb unclean code blocks")
}
$log | Set-Content -Encoding utf8 (Join-Path $Out 'convert.log')
"groups=$($dirs.Count)  errors=" + ($log | ? { $_ -match 'ERROR' }).Count + "  log=" + (Join-Path $Out 'convert.log')
