@echo off
rem AR40IME installer - patched build.
rem Patched behaviour: no crash when typing '8'; new words need no reboot.
rem Run as Administrator. Existing DLLs are renamed to .bak, never deleted.
setlocal

rem On 32-bit cmd, relaunch through Sysnative so that System32 means the 64-bit folder.
if not "%PROCESSOR_ARCHITEW6432%"=="" (
  if exist "%SystemRoot%\Sysnative\cmd.exe" (
    %SystemRoot%\Sysnative\cmd.exe /c ""%~f0" %*"
    exit /b
  )
)

net session >nul 2>&1
if errorlevel 1 (
  echo [ERROR] Run this file as Administrator.
  pause
  exit /b 1
)

if exist "%SystemRoot%\SysWOW64" (
  call :doinst "%~dp0x86" "%SystemRoot%\SysWOW64"
  call :doinst "%~dp0x64" "%SystemRoot%\System32"
) else (
  call :doinst "%~dp0x86" "%SystemRoot%\System32"
)

echo.
echo Done.
echo If any step said "file in use", close every program that used the input
echo method, or reboot, then run this file again.
pause
exit /b 0

:doinst
rem %1 = source folder, %2 = target system folder
if not exist "%~1\ar40ime.dll" goto :eof
if not exist "%~2\regsvr32.exe" goto :eof
echo Installing %~1  to  %~2
if exist "%~2\ar40ime.dll" "%~2\regsvr32.exe" /u /s "%~2\ar40ime.dll"
if exist "%~2\ar40ime.dll" (
  if exist "%~2\ar40ime.dll.bak" del /q "%~2\ar40ime.dll.bak"
  move /y "%~2\ar40ime.dll" "%~2\ar40ime.dll.bak" >nul
)
copy /y "%~1\ar40ime.dll" "%~2\ar40ime.dll" >nul
if not exist "%~2\ar40ime.dll" echo [WARN] copy failed - file in use; close programs or reboot, then run again.
if exist "%~2\ar40ime.dll" (
  if not exist "%~2\array40.txt" copy /y "%~dp0array40.txt" "%~2\array40.txt" >nul
  "%~2\regsvr32.exe" /s "%~2\ar40ime.dll"
  if exist "%~2\ar40ime.dll.bak" echo backup kept: %~2\ar40ime.dll.bak
)
goto :eof
