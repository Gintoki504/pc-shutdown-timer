@echo off
title PC Shutdown Timer

:menu
cls
echo ==========================
echo   PC Shutdown Timer
echo ==========================
echo.
echo 1 ^) Set shutdown timer
echo 2 ^) Cancel scheduled shutdown
echo 3 ^) Exit
echo.
set /p choice=Choose an option (1-3): 

if "%choice%"=="1" goto setTimer
if "%choice%"=="2" goto cancel
if "%choice%"=="3" goto end
goto menu

:setTimer
cls
echo ==========================
echo   Set Shutdown Timer
echo ==========================
set /p mins=Enter minutes before shutdown: 

REM convert minutes to seconds
set /a secs=mins*60

echo.
echo Your PC will shut down in %mins% minute(s) (%secs% second(s)).
shutdown /s /t %secs%

echo.
echo Shutdown scheduled. To cancel later, run this script and choose option 2.
pause
goto menu

:cancel
cls
echo ==========================
echo   Cancel Shutdown
echo ==========================
shutdown /a
echo.
echo If a shutdown was scheduled, it has been cancelled.
pause
goto menu

:end
exit
