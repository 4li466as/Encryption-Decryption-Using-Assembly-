@echo off
echo Building Cyber-Locker 4.0...
set IRVINE_PATH=C:\Users\4li46\Downloads\Irvine32-master\Irvine32-master

:: Assemble
ml /c /Zd /coff /I"%IRVINE_PATH%" cyber_locker.asm
if %ERRORLEVEL% neq 0 goto :error

:: Link
link /SUBSYSTEM:CONSOLE /LIBPATH:"%IRVINE_PATH%" cyber_locker.obj Irvine32.lib kernel32.lib user32.lib
if %ERRORLEVEL% neq 0 goto :error

echo.
echo Build Successful! Run cyber_locker.exe to start.
goto :eof

:error
echo.
echo Build Failed. Please ensure MASM is installed and IRVINE_PATH is correct.
