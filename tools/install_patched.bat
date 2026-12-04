@echo off
rem Install the patched DLLs (this repo's patched folder) into System32 and SysWOW64.
rem Requires Administrator. Existing DLLs are renamed to .bak, not deleted.
setlocal
net session >nul 2>&1
if errorlevel 1 (
  echo [ERROR] Run this file as Administrator.
  pause
  exit /b 1
)

set SRC=%~dp0..\patched

echo [1/4] unregister ar40ime.dll
"%SystemRoot%\SysWOW64\regsvr32.exe" /u /s "%SystemRoot%\SysWOW64\ar40ime.dll"
"%SystemRoot%\System32\regsvr32.exe" /u /s "%SystemRoot%\System32\ar40ime.dll"

echo [2/4] SysWOW64 (32-bit)
if exist "%SystemRoot%\SysWOW64\ar40ime.dll" (
  if exist "%SystemRoot%\SysWOW64\ar40ime.dll.bak" del /q "%SystemRoot%\SysWOW64\ar40ime.dll.bak"
  move /y "%SystemRoot%\SysWOW64\ar40ime.dll" "%SystemRoot%\SysWOW64\ar40ime.dll.bak" >nul
)
copy /y "%SRC%\Ar40IME_x86_share7.dll" "%SystemRoot%\SysWOW64\ar40ime.dll" >nul

echo [3/4] System32 (64-bit)
if exist "%SystemRoot%\System32\ar40ime.dll" (
  if exist "%SystemRoot%\System32\ar40ime.dll.bak" del /q "%SystemRoot%\System32\ar40ime.dll.bak"
  move /y "%SystemRoot%\System32\ar40ime.dll" "%SystemRoot%\System32\ar40ime.dll.bak" >nul
)
copy /y "%SRC%\Ar40IME_x64_share7.dll" "%SystemRoot%\System32\ar40ime.dll" >nul

echo [4/4] register ar40ime.dll
"%SystemRoot%\SysWOW64\regsvr32.exe" /s "%SystemRoot%\SysWOW64\ar40ime.dll"
"%SystemRoot%\System32\regsvr32.exe" /s "%SystemRoot%\System32\ar40ime.dll"

echo done.
pause
