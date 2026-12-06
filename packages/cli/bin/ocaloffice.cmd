@echo off
rem ocaloffice launcher for the packaged Windows app: <install>\resources\cli\ocaloffice.cmd
setlocal
set ELECTRON_RUN_AS_NODE=1
"%~dp0..\..\Ocal Office.exe" "%~dp0genoffice.cjs" %*
endlocal
