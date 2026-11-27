@echo off
rem Builds the engine's command-line programs into build\ and, given the game folder, runs the self-test.
rem   tools\build.cmd [game folder]        (or set IZZY_GAME=<game folder>)
rem Compiler: TinyCC in tools\tcc (see README), else tcc / gcc / clang from PATH.
setlocal
set ROOT=%~dp0..
set OUT=%ROOT%\build
set GAME=%~1
if "%GAME%"=="" set GAME=%IZZY_GAME%
set CC=
if exist "%~dp0tcc\tcc.exe" set CC="%~dp0tcc\tcc.exe"
if not defined CC where tcc >nul 2>nul && set CC=tcc
if not defined CC where gcc >nul 2>nul && set CC=gcc -std=c99 -Wall -O1
if not defined CC where clang >nul 2>nul && set CC=clang -std=c99 -Wall -O1
if not defined CC (echo No C compiler found - put TinyCC in tools\tcc, see README. & exit /b 2)
if not exist "%OUT%" mkdir "%OUT%"
cd /d "%ROOT%\src"
set SRC=izzy_common.c dat.c cels.c vet.c take.c builtins.c render.c stage.c scene.c vep.c savegame.c resource.c config.c ui.c audio.c game.c app.c vepc.c avi.c indeo3.c
for %%T in (selftest scene_render game_run vep_tool avi_dump stress) do (
    %CC% -o "%OUT%\%%T.exe" %SRC% tests\%%T.c || exit /b 1
)
echo Built selftest, scene_render, game_run, vep_tool, avi_dump and stress in build\
if "%GAME%"=="" (
    echo No game folder given: skipping the self-test. Run: tools\build.cmd "C:\path\to\your\Izzy game folder"
    exit /b 0
)
if not exist "%GAME%\IZZY.DIR" (echo "%GAME%" does not hold the game files ^(IZZY.DIR missing^). & exit /b 2)
if not exist "%OUT%\test-output" mkdir "%OUT%\test-output"
cd /d "%OUT%\test-output"
"%OUT%\selftest.exe" "%GAME%" "%OUT%\test-output"
