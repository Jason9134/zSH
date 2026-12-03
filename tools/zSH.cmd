@echo off
setlocal EnableExtensions

set "_prodNameShort=zSH"
set "_prodNameLong=zShellHost"
set "_scriptName=zSH.cmd"


set "_ArgAmd64      =false"
set "_ArgChecked    =false"
set "_ArgFree       =false"
set "_ArgPocketPC   =false"
set "_Argx86        =false"
set "_ArgVerbose    =false"
set "_ArgEditEnv    =false"

set "_HasAmd64      =false"
set "_HasPocketPC   =false"
set "_HasFree       =false"
set "_HasChecked    =false"
set "_HasVerbose    =false"


:parseArguments

if "%~1"=="" goto validateArguments

if /I "%~1"=="Amd64" (
    set "_HasAmd64=true"
    shift
    goto parseArguments
)

if /I "%~1"=="PocketPC" (
    set "_HasPocketPC=true"
    shift
    goto parseArguments
)

if /I "%~1"=="Free" (
    set "_HasFree=true"
    shift
    goto parseArguments
)

if /I "%~1"=="Checked" (
    set "_HasChecked=true"
    shift
    goto parseArguments
)

if /I "%~1"=="Verbose" (
    set "_HasVerbose=true"
    shift
    goto parseArguments
)

echo Unknown argument: %~1
echo.
goto usage


:validateArguments
if "%_HasPocketPC%"=="true" (
    if "%_HasAmd64%"=="true" (
        echo PocketPC must not be combined with Win64.
        echo.
        goto usage
    )
)

if "%_HasFree%"=="true" if "%_HasChecked%"=="true" (
    echo Free and Checked cannot be used together.
    echo.
    goto usage
)


if "%_HasAmd64%"=="true" ( set "_ArgAmd64=true" )

if "%_HasPocketPC%"=="true" (
    set "_ArgPocketPC=true"
) else if not "%_HasWin64%"=="true" (
    set "_Argx86=true"
)

if "%_HasFree%"=="true" ( set "_ArgFree=true" ) else ( set "_ArgChecked=true" )
if "%_HasVerbose%"=="true" ( set "_ArgVerbose=true" )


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
echo Writing build machine's start to BuildMachines.txt...

for /f "tokens=1-3 delims=." %%a in ('date /t') do (
    set "day=%%a"
    set "month=%%b"
    set "year=%%c"
)

for /f "tokens=1-2 delims=: " %%a in ('time /t') do (
    set "hour=%%a"
    set "minute=%%b"
)

set "day=%day: =%"
set "month=%month: =%"
set "year=%year: =%"
set "hour=%hour: =%"
set "minute=%minute: =%"

if 1%hour% LSS 110 set "hour=0%hour%"
if 1%minute% LSS 110 set "minute=0%minute%"


call "tools\shuser.cmd"
::if exist "%SELF%\setenv.cmd" (
::    call "%SELF%\setenv.cmd"
::) else (
::call "tools\shuser.cmd"    
::)

set "datetime=%day%-%month%-%year% %hour%-%minute%"
echo %username% @ %computername% started %datetime% >> "%buildmachines%"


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
echo   Amd64       Use AMD64 architecture (requires Win64)
echo   Free        Free build configuration
echo   PocketPC    Build for PocketPC
echo   Verbose     Enable verbose output
echo.

:EOF