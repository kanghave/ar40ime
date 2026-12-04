@echo off

IF "%PROCESSOR_ARCHITEW6432%"=="" GOTO native

	REM For Windows Vista/7 and later, Microsoft has provided a “backdoor” to WOW64 filesystem/registry redirection, in the form of a pseudo-directory %SystemRoot%\Sysnative (eg. C:\Windows\Sysnative). This pseudo-directory is not visible in directory listings and does not exist for native 64-bit processes. It exists for WOW64 processes only and can be used to access the native 64-bit system32 directory.
	%SystemRoot%\Sysnative\cmd.exe /c %0 %*
	exit

:native

	set sm=:inst
	if exist "%SystemRoot%\System32\Ar40IME.dll" set sm=:uninst
	if exist "%SystemRoot%\SysWOW64\Ar40IME.dll" set sm=:uninst
	
	if exist "%SystemRoot%\SysWOW64" (
		call %sm% "%~dp0x86" "%SystemRoot%\SysWOW64"
		call %sm% "%~dp0x64" "%SystemRoot%\System32"
	) else (
		call %sm% "%~dp0x86" "%SystemRoot%\System32"
	)

	echo %tt%[行列40鍵輸入法]完成.
	pause
	goto :EOF
		
:inst  
	set tt=安裝  
	copy "%~dp0array40.txt" "%~2\array40.txt" /y >nul
	copy "%~1\Ar40IME.dll"  "%~2\Ar40IME.dll" /y >nul
	 "%~2\regsvr32.exe" /s  "%~2\Ar40IME.dll" 
	goto :EOF

:uninst
	set tt=解除
	if not exist "%~2\Ar40IME.dll" 	goto :EOF
	"%~2\regsvr32.exe" /s /u "%~2\Ar40IME.dll" 	
	del "%~2\Ar40IME.dll" /q
	if exist "%~2\Ar40IME.dll" goto error
	del "%~2\array40.txt" /q
	goto :EOF

:error
	echo %tt%失敗!!
	pause
	exit
	 