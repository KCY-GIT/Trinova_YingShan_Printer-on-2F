@echo off
chcp 65001 >nul
cd /d "%~dp0"
set "CSC=%WINDIR%\Microsoft.NET\Framework64\v4.0.30319\csc.exe"
if not exist "%CSC%" set "CSC=%WINDIR%\Microsoft.NET\Framework\v4.0.30319\csc.exe"
echo 正在编译 打印机直连工具.exe ...
"%CSC%" /nologo /target:winexe /codepage:65001 /optimize+ ^
  /out:"打印机直连工具.exe" ^
  /reference:System.dll /reference:System.Core.dll /reference:System.Drawing.dll ^
  /reference:System.Windows.Forms.dll /reference:System.Management.dll ^
  PrintDirect.cs
if errorlevel 1 (
  echo.
  echo 编译失败，请把上面的错误信息发给开发者。
) else (
  echo.
  echo 编译成功：打印机直连工具.exe
)
pause
