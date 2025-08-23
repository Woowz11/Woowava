@echo off
chcp 65001 >nul
luajit "..\main\source\Main.lua" Compile "%~dp0Test.wov"
pause