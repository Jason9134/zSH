@echo off
if /I "%_ArgVerbose%" == "true" @echo on
if  NOT defined "%zSH_ran%" echo Please run this in a zShellHost Prompt! && goto EOF
if /I "%_ArgNoBinplace%" == "true" echo No Binplace is true. Skipping Binplace... && goto EOF
:EOF