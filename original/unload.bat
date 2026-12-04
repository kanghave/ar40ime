echo off
echo "開始卸載行列40鍵輸入法"
C:\Windows\SysWOW64\regsvr32.exe /u C:\Windows\SysWOW64\ar40ime.dll
C:\Windows\System32\regsvr32.exe /u C:\Windows\System32\ar40ime.dll
:del c:\Windows\SysWOW64\array40.txt
:del c:\Windows\System32\array40.txt
echo "卸載行列40鍵輸入法成功"
pause