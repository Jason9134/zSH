@echo off
if NOT "%zSH_ran%" == "1" echo Please run this from a zShellHost prompt! && goto :EOF
start /wait "%EDITOR%" "%SELF%\setenv.cmd"
call %SELF%\setenv.cmd
:EOF