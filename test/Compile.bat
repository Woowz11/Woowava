@echo off
chcp 65001 >nul
lua "..\main\source\Main.lua" Compile "%~dp0Test.wov"
pause