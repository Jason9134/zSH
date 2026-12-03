@echo off
if /I "%_ArgVerbose%" == "true" @echo on
if /I "%_ArgEditEnv" == "true" goto EditEnv
if NOT exist "%SELF%\setenv.cmd" goto setenvAlreadyExists

md "%SELF%"

echo REM                                                                                >>"%SELF%\setenv.cmd"
echo REM This is where you add your private build environment settings.                 >>"%SELF%\setenv.cmd"
echo REM Usually, this only consists of your favorite editor settings.                  >>"%SELF%\setenv.cmd"
echo REM                                                                                >>"%SELF%\setenv.cmd"
echo REM If you want %_prodName% to use your editor (notepad is the default),           >>"%SELF%\setenv.cmd"
echo REM set the editor variable in developer\%username%\edit.cmd                       >>"%SELF%\setenv.cmd"
echo REM to your editor name.                                                           >>"%SELF%\setenv.cmd"
echo REM                                                                                >>"%SELF%\setenv.cmd"
echo REM You may have to add some entries to the path to find your editor.              >>"%SELF%\setenv.cmd"
echo REM                                                                                >>"%SELF%\setenv.cmd"
echo REM Note: Whatever you add to the path will have NO effect on the build tools      >>"%SELF%\setenv.cmd"
echo REM                                                                                >>"%SELF%\setenv.cmd"
echo REM When you're done editing this file, save it and exit.                          >>"%SELF%\setenv.cmd"
echo REM                                                                                >>"%SELF%\setenv.cmd"
echo REM                                                                                >>"%SELF%\setenv.cmd"
echo REM If you have multiple machines, add another COMPUTERNAME test as below          >>"%SELF%\setenv.cmd"
echo REM                                                                                >>"%SELF%\setenv.cmd"
echo REM                                                                                >>"%SELF%\setenv.cmd"
echo if "%%COMPUTERNAME%%" == "%ComputerName%" goto Do%ComputerName%                    >>"%SELF%\setenv.cmd"
echo REM                                                                                >>"%SELF%\setenv.cmd"
echo echo %%COMPUTERNAME%% is unknown - Please update %%SELF%%\setenv.cmd               >>"%SELF%\setenv.cmd"
echo goto :EOF                                                                          >>"%SELF%\setenv.cmd"
echo REM                                                                                >>"%SELF%\setenv.cmd"
echo :Do%ComputerName%                                                                  >>"%SELF%\setenv.cmd"
echo REM                                                                                >>"%SELF%\setenv.cmd"
echo REM *** Add your private environment settings for computer: %COMPUTERNAME% here ***>>"%SELF%\setenv.cmd"
echo REM path=%%path%%;^<**Your path here**^>                                           >>"%SELF%\setenv.cmd"
echo REM set EDITOR=^<**Your editor name here**^>                                       >>"%SELF%\setenv.cmd"
echo REM                                                                                >>"%SELF%\setenv.cmd"
echo goto :EOF                                                                          >>"%SELF%\setenv.cmd"

:EditEnv
start /wait notepad "%SELF%\setenv.cmd"

:setenvAlreadyExists
echo Current user is now: %username%

:EOF