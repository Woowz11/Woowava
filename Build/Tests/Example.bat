@echo off
wov tocpp Example.wov Example.cpp

if ERRORLEVEL 1 (
    pause
)