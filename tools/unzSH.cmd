@echo off
if NOT "%zSH_ran%" == "1" echo To unzSH a prompt you first have to zSH it! && goto :EOF
set zSH_ran=0
echo Done
:EOF