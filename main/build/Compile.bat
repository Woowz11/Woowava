@echo off
cd /d %~dp0\..
clang++ -std=c++17 -O2 -Wall source\*.cpp -o build/WOV.exe
if errorlevel 1 (
    echo Error with compile WOV!
    pause
    exit /b 1
)
echo WOV compiled!