# One-step refresh of the IZZY.EXE decompilation from names.csv:
#   applies names/comments (ApplyIzzyNames), [optionally applies types (ApplyIzzyTypes)],
#   re-exports decompiled C (ExportDecomp) and the function index (ExportIndex), then prints progress.
param([switch]$NoExport)
$tools = Split-Path $PSScriptRoot -Parent                     # tools\ (Ghidra, the JDK)
$env:JAVA_HOME = Join-Path $tools 'jdk-25'
$out = Join-Path $PSScriptRoot 'out\IZZY'
# refresh generated type inputs from the previous export (Stage fields learn from Fix-WrappedFields)
& (Join-Path $PSScriptRoot 'types\Build-StageFields.ps1') | Out-Null
& (Join-Path $PSScriptRoot 'types\Build-Params.ps1') | Out-Null
$scripts = @('-preScript', 'ApplyIzzyNames.java')
if (Test-Path (Join-Path $PSScriptRoot 'ghidra_scripts\ApplyIzzyTypes.java')) { $scripts += @('-preScript', 'ApplyIzzyTypes.java') }
if (-not $NoExport) { $scripts += @('-postScript', 'ExportDecomp.java', $out, '-postScript', 'ExportIndex.java', $out, '-postScript', 'ExportAsm.java', $out) }
& (Join-Path $tools 'ghidra_12.2_PUBLIC\support\analyzeHeadless.bat') (Join-Path $PSScriptRoot 'ghidra_project') Izzy `
    -process IZZY.EXE -noanalysis -scriptPath (Join-Path $PSScriptRoot 'ghidra_scripts') @scripts `
    -log (Join-Path $PSScriptRoot 'out\IZZY.update.log') |
    Select-String -CaseSensitive 'ApplyIzzy|ExportDecomp:|ExportIndex:|ExportAsm:|no function|ERROR ' | ForEach-Object { $_.Line.Trim() }
if (-not $NoExport) { & (Join-Path $PSScriptRoot 'types\Fix-WrappedFields.ps1') }
& (Join-Path $PSScriptRoot 'Get-DecompProgress.ps1')
