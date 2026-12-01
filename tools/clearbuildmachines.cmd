@echo off

if not defined zSH_ran (echo Please run this from a zSH prompt! && goto :eof)
net session >nul 2>&1
if %errorlevel% == 0 (
    del "%buildmachines%"
    echo ************************************* >> "%buildmachines%"
    echo Build Machines file has been cleared.
) else (
    echo You need Administrator permissions to clear the BuildMachines.txt file!
)

:eof