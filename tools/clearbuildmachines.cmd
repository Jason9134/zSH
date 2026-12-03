@echo off

if not defined zSH_ran (echo Please run this from a zSH prompt! && goto :eof)

del "%buildmachines%"
echo ************************************* >> "%buildmachines%"
echo Build Machines file has been cleared!

:eof