@echo off
rem Builds IzzyQuest.exe, the Windows version of the game, into build\ (a 32-bit program; runs on 32- and 64-bit
rem Windows). Given the game folder, it also copies IzzyQuest.exe there, ready to double-click.
rem   tools\build_win.cmd [game folder]    (or set IZZY_GAME=<game folder>)
rem Needs TinyCC's 32-bit compiler, tools\tcc\i386-win32-tcc.exe (see README).
setlocal
set ROOT=%~dp0..
set OUT=%ROOT%\build
set GAME=%~1
if "%GAME%"=="" set GAME=%IZZY_GAME%
set CC="%~dp0tcc\i386-win32-tcc.exe"
if not exist %CC% (echo tools\tcc\i386-win32-tcc.exe not found - see README. & exit /b 2)
if not exist "%OUT%" mkdir "%OUT%"
cd /d "%ROOT%\src"
set SRC=izzy_common.c dat.c cels.c vet.c take.c builtins.c render.c stage.c scene.c vep.c savegame.c resource.c config.c ui.c audio.c game.c app.c vepc.c avi.c indeo3.c
%CC% -Wl,-subsystem=windows -o "%OUT%\IzzyQuest.exe" %SRC% win\izzy_win.c -luser32 -lgdi32 -lkernel32 || exit /b 1
echo Built build\IzzyQuest.exe
if "%GAME%"=="" exit /b 0
if not exist "%GAME%\IZZY.DIR" (echo "%GAME%" does not hold the game files ^(IZZY.DIR missing^). & exit /b 2)
copy /y "%OUT%\IzzyQuest.exe" "%GAME%\IzzyQuest.exe" >nul && echo Copied IzzyQuest.exe to "%GAME%"
