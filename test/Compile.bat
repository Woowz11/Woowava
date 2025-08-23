@echo off
cd /d %~dp0
call ..\main\build\Compile.bat
..\main\build\WOV.exe "Test.wov"
pause