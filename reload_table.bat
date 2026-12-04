@echo off
rem Replace array40.txt in System32 and SysWOW64 without rebooting.
rem Run as Administrator. Edit array40.txt in this folder first.
rem Programs already using the input method keep the old table in memory:
rem close them and start them again to see the new words.
setlocal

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

if not exist "%~dp0array40.txt" (
  echo [ERROR] array40.txt not found in %~dp0
  pause
  exit /b 1
)

echo [1/3] unregister ar40ime.dll
"%SystemRoot%\SysWOW64\regsvr32.exe" /u /s "%SystemRoot%\SysWOW64\ar40ime.dll"
"%SystemRoot%\System32\regsvr32.exe" /u /s "%SystemRoot%\System32\ar40ime.dll"

echo [2/3] swap array40.txt (old file renamed, new file copied in)
"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -ExecutionPolicy Bypass -File "%~dp0swap_table.ps1" -Src "%~dp0array40.txt"
if errorlevel 1 (
  echo [ERROR] table swap failed.
  pause
  exit /b 1
)

echo [3/3] register ar40ime.dll
"%SystemRoot%\SysWOW64\regsvr32.exe" /s "%SystemRoot%\SysWOW64\ar40ime.dll"
"%SystemRoot%\System32\regsvr32.exe" /s "%SystemRoot%\System32\ar40ime.dll"

echo.
echo Done. Close and restart the programs that use the input method to see new words.
pause
exit /b 0
