@echo off
if not defined zSH_ran (echo Please run this from a zSH prompt! && goto :eof)

net session >nul 2>&1
if %errorlevel% == 0 (
    if "%1" == "full" (
        rmdir /s /q "developer"
        md "developer"
    ) else (
        rmdir /s /q "developer\%username%"
    )
) else (
    echo You need Administrator permissions to clear the developer directory!
)
:eof