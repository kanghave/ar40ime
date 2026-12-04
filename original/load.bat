@echo off
rem Original package's table loader, paths made relative (was C:\Ar40IME).
rem This is the pre-patch way: the table is copied over the in-use file.
rem While any program has the input method loaded, the copy fails with
rem "file in use". Original README says: close the programs or reboot first.
rem Use the patched version (tools\reload_table.bat) if you want no reboot.
setlocal
net session >nul 2>&1
if errorlevel 1 (
  echo [ERROR] Run this file as Administrator.
  pause
  exit /b 1
)

echo [1/2] copy array40.txt
copy "%~dp0array40.txt" "%SystemRoot%\SysWOW64\array40.txt" /y
copy "%~dp0array40.txt" "%SystemRoot%\System32\array40.txt" /y

echo [2/2] register ar40ime.dll
"%SystemRoot%\SysWOW64\regsvr32.exe" /s "%SystemRoot%\SysWOW64\Ar40IME.dll"
"%SystemRoot%\System32\regsvr32.exe" /s "%SystemRoot%\System32\Ar40IME.dll"

echo done. If the copy failed, close every program that used the input method, or reboot.
pause
