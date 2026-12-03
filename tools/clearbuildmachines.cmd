@echo off

if NOT "%zSH_ran%" == "1" echo Please run this from a zSH prompt! && goto :EOF

del "%buildmachines%"
echo ************************************* >> "%buildmachines%"
echo Build Machines file has been cleared!

:EOF