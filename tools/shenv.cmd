@echo off
set "root=%~d0"
set "src=%root%\src"
set "toolsdir=%src%\tools"
set "compilers=%toolsdir%\x86"

set "binariesdir=binaries"
set "make=%compilers%\make.exe"
set "gcc=%compilers%\gcc.exe"
set "perl=%compilers%\perl.exe"
set "buildmachines=%toolsdir%\BuildMachines.txt"
set "SELF=developer\%username%"


@rem this must come last or else it will cause a BVT break
set "zSH_ran=1"

