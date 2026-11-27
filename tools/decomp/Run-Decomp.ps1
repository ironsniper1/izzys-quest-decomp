# Re-imports an NE binary into the Ghidra project, runs auto-analysis, and exports decompiled C to out\<name>\.
# Usage: .\Run-Decomp.ps1 [-Exe bin\IZZY.EXE]    (-Gui to just open the Ghidra GUI instead)
# -Exe: your copy of IZZY.EXE (default: $env:IZZY_GAME\IZZY.EXE, else tools\decomp\bin\IZZY.EXE)
param([string]$Exe = $(if ($env:IZZY_GAME) { Join-Path $env:IZZY_GAME 'IZZY.EXE' } else { Join-Path $PSScriptRoot 'bin\IZZY.EXE' }), [switch]$Gui)
$tools  = Split-Path $PSScriptRoot -Parent
$ghidra = Join-Path $tools 'ghidra_12.2_PUBLIC'
$env:JAVA_HOME = Join-Path $tools 'jdk-25'
if ($Gui) { & (Join-Path $ghidra 'ghidraRun.bat'); return }
$name = [IO.Path]::GetFileNameWithoutExtension($Exe)
$out  = Join-Path $PSScriptRoot "out\$name"
New-Item -ItemType Directory -Force (Join-Path $PSScriptRoot 'ghidra_project'), $out | Out-Null
& (Join-Path $ghidra 'support\analyzeHeadless.bat') (Join-Path $PSScriptRoot 'ghidra_project') Izzy `
    -import $Exe -overwrite `
    -scriptPath (Join-Path $PSScriptRoot 'ghidra_scripts') -postScript ExportDecomp.java $out `
    -log (Join-Path $PSScriptRoot "out\$name.headless.log")
