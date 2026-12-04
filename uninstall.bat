@echo off
rem Remove AR40IME from the system.
rem If install.bat left a .bak, the previous DLL is restored.
rem array40.txt (your word table) is NOT deleted.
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

call :douninst "%SystemRoot%\SysWOW64"
call :douninst "%SystemRoot%\System32"

echo.
echo Done.
pause
exit /b 0

:douninst
if not exist "%~1\ar40ime.dll" goto :eof
if not exist "%~1\regsvr32.exe" goto :eof
echo Removing %~1\ar40ime.dll
"%~1\regsvr32.exe" /u /s "%~1\ar40ime.dll"
del /q "%~1\ar40ime.dll" >nul 2>&1
if exist "%~1\ar40ime.dll" (
  echo [WARN] cannot delete %~1\ar40ime.dll - close programs or reboot, then run again.
  goto :eof
)
if exist "%~1\ar40ime.dll.bak" (
  move /y "%~1\ar40ime.dll.bak" "%~1\ar40ime.dll" >nul
  "%~1\regsvr32.exe" /s "%~1\ar40ime.dll"
  echo restored previous DLL: %~1\ar40ime.dll
)
goto :eof
