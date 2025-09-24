@echo off
rtc -s -o "wov.exe" "..\Source" "..\Source\Main.lua"

if ERRORLEVEL 1 (
    pause
)