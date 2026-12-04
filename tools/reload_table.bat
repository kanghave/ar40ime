@echo off
rem Reload the character table for AR40IME (no reboot needed).
rem Requires Administrator.
setlocal
net session >nul 2>&1
if errorlevel 1 (
  echo [ERROR] Run this file as Administrator.
  pause
  exit /b 1
)

set TABLE=%~dp0..\array40.txt
if not exist "%TABLE%" (
  echo [ERROR] array40.txt not found: %TABLE%
  echo Put your array40.txt in the repository root folder.
  pause
  exit /b 1
)

echo [1/3] unregister ar40ime.dll
"%SystemRoot%\SysWOW64\regsvr32.exe" /u /s "%SystemRoot%\SysWOW64\ar40ime.dll"
"%SystemRoot%\System32\regsvr32.exe" /u /s "%SystemRoot%\System32\ar40ime.dll"

echo [2/3] replace array40.txt in System32 and SysWOW64
"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -ExecutionPolicy Bypass -File "%~dp0swap_table.ps1" -Src "%TABLE%"

echo [3/3] register ar40ime.dll
"%SystemRoot%\SysWOW64\regsvr32.exe" /s "%SystemRoot%\SysWOW64\ar40ime.dll"
"%SystemRoot%\System32\regsvr32.exe" /s "%SystemRoot%\System32\ar40ime.dll"

echo done.
pause
