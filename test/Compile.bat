@echo off
cd /d %~dp0
call ..\main\build\Compile.bat
..\main\build\WOV.exe "%~dp0Test.wov"
pause