@echo off
setlocal EnableExtensions

set "_prodNameShort=zSH"
set "_prodNameLong=zShellHost"
set "_scriptName=zSH.cmd"


set "_prodNameShort=zSH"
set "_prodNameLong=zShellHost"
set "_scriptName=zSH.cmd"

set "_ArgAmd64=false"
set "_ArgChecked=false"
set "_ArgFree=false"
set "_ArgNoBinplace=false"
set "_Argx86=false"
set "_ArgVerbose=false"
set "_ArgEditEnv=false"

:parseArguments

:NextArg

if "%1" == "help"           goto usage
if "%1" == "-?"             goto usage
if "%1" == "/?"             goto usage
if "%1" == "-help"          goto usage
if "%1" == "/help"          goto usage

if /I "%1" == "Amd64"            set "_ArgAmd64=true"       && goto ArgOk
if /I "%1" == "Free"             set "_ArgFree=true"        && goto ArgOk
if /I "%1" == "NoBinplace"       set "_ArgNoBinplace=true"  && goto ArgOk
if /I "%1" == "Verbose"          set "_ArgVerbose=true"     && goto ArgOk
if /I "%1" == "EnvEdit"          set "_ArgEnvEdit=true"     && goto ArgOk

if NOT "%1" == "" echo Unknown Argument: %1 && goto usage

if "%1" == "" goto Begin

:ArgOk
shift
goto NextArg

:Begin 

if NOT "%_ArgAmd64%"    == "true" ( set "_Argx86=true" )
if NOT "%_ArgFree%"     == "true" ( set "_ArgChecked=true" )


if "%zSH_ran%" == "1" (
    echo You don't need to run zSH in this session again.
    echo %_prodNameShort% already has been run in this session.
    echo.
    echo If you want to edit your private build environment
    echo variables, please run tools\editvars.cmd
    goto :EOF
)

call "tools\shenv.cmd"

REM The following variables are merely there for building the
REM window title and serve no other use. If those are modified
REM without changing their properties and usages, this will
REM cause an initialization break.

if "%_Argx86%"       == "true" ( set "_BuildArch = x86"   )
if "%_ArgAmd64%"     == "true" ( set "_BuildArch = amd64" )
if "%_ArgPocketPC%"  == "true" ( set "_BuildArch = arm64" )
if "%_ArgFree%"      == "true" ( set "_BuildType = fre"   )
if "%_ArgChecked%"   == "true" ( set "_BuildType = chk"   )

if "%_ArgVerbose%" == "true" (
    echo Build Arch: %_BuildArch%
    echo Build Type: %_BuildType%
)

if NOT exist "%binariesdir%" (
    md "%binariesdir%"
)

echo Updates complete

for /f "tokens=1-3 delims=." %%a in ('date /t') do (
    set "day=%%a"
    set "month=%%b"
    set "year=%%c"
)

for /f "tokens=1-2 delims=: " %%a in ('time /t') do (
    set "hour=%%a"
    set "minute=%%b"
)

::set "day=%day: =%"
::set "month=%month: =%"
::set "year=%year: =%"
::set "hour=%hour: =%"
::set "minute=%minute: =%"

::if 1%hour% LSS 110 set "hour=0%hour%"
::if 1%minute% LSS 110 set "minute=0%minute%"


call "tools\shuser.cmd"
::if exist "%SELF%\setenv.cmd" (
::    call "%SELF%\setenv.cmd"
::) else (
::call "tools\shuser.cmd"    
::)

::if "%_ArgVerbose" == "true" echo Writing build machine's start to BuildMachines.txt...
::set "datetime=%day%-%month%-%year% %hour%-%minute%"
::echo %username% @ %computername% started %datetime% >> "%buildmachines%"


title Build Window: binaries in: %binariesdir%

echo Current build machine is now: %computername%

:end
endlocal & set "zSH_ran=1"
exit /b


:usage

echo Usage:
echo.
echo zSH.cmd [Win64 Amd64] [Free^|Checked] [PocketPC] [Verbose]
echo.
echo Arguments:
echo.
echo   Amd64       Use AMD64 architecture
echo   Free        Free build configuration
echo   Verbose     Enable verbose output
echo   NoBinplace  Skipps Binplacing while building
echo   EditEnv     This opens and recalls your setenv file if you want to edit it
echo.

:EOF