@echo off
if /I "%_ArgVerbose%" == "true" @echo on

:usage
echo logmsg.cmd: logs a message to screen and a file.
echo Usage: logmsg.cmd <"Message"> </t>
echo.
echo "Message": The Message to log
echo        /t: If /t is set, the log will be timestamped
echo.
echo You need to define _Logfile and _ScriptName in 
echo your batchfile to make it work correctly!

:EOF