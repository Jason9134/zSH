@echo off
if "%_ArgVerbose%" == "true" @echo on

set "zSHDrive=%~d0"
set "zSHSourceRoot=%zSHDrive%\src"
set "zSHToolPath=%zSHSourceRoot%\tools"

set "binariesdir=binaries"
set "SELF=developer\%username%"


@rem this must come last or else it will cause a BVT break
set "zSH_ran=1"

