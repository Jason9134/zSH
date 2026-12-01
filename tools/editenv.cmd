@echo off
if not zSH_ran == "1" (echo Please run this from a zShellHost prompt! && goto :eof)
start /wait %editor% %self%\setenv.cmd
call %self%\setenv.cmd
:eof