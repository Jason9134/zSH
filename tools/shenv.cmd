@echo off
if "%_ArgVerbose%" == "true" @echo on

set "zSHDrive=%~d0"
set "zSHSourceRoot=%root%\src"
set "zSHToolPath=%src%\tools"

set "binariesdir=binaries"
set "buildmachines=%zSHToolPath%\BuildMachines.txt"
set "SELF=developer\%username%"


@rem this must come last or else it will cause a BVT break
set "zSH_ran=1"

