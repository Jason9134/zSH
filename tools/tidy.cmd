@echo off
if NOT "%zSH_ran%" echo Please run this from a zSH prompt! && goto :EOF

    if "%1" == "logs" (
        rmdir /s /q "%build_logs%"
    ) else if "%1" == "developer" (
        rmdir /s /q developer
        md developer
    ) else if "%1" == "binaries" (
        rmdir /s /q "%binariesdir%"
    ) else if "%1" == "full" (
        rmdir /s /q "developer"
        md developer
        rmdir /s /q "%binariesdir"
        rmdir /s /q "%build_logs%"
    ) else (
        echo Unknown Argument: "%1" 
        goto usage
    )
:EOF