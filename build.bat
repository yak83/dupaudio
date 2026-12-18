@echo off
setlocal

echo Building dupaudio.exe

REM shut down dupaudio if already running
if "%1" == "stop" goto stop
goto skipstop

:stop
dupaudio --stop
set wasstopped=1

:skipstop

REM confirm compiler is in path
where rc.exe
if %errorlevel% == 1 goto notools
where cl.exe
if %errorlevel% == 1 goto notools

REM compile resources and executable
rc /nologo dupaudio.rc
cl /nologo /O2 /EHsc /std:c++17 /W4 /MT /DUNICODE /D_UNICODE dupaudio.cpp dupaudio.res /Fe:dupaudio.exe /link /SUBSYSTEM:WINDOWS ole32.lib avrt.lib shell32.lib user32.lib advapi32.lib gdi32.lib

REM clean up
del /q dupaudio.res
del /q dupaudio.obj

echo Build complete.
echo.

if "%1" == "stop" goto restart
goto end

:restart
echo Restarting 'dupaudio' app
start dupaudio
goto end

:notools
echo Compiler not found. Make sure Visual Studio Native Tools Command Prompt is used, or that rc.exe and cl.exe
echo are available in PATH and working correctly.
echo.

:end
endlocal