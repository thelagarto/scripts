@echo off setlocal EnableDelayedExpansion

set "USER=" for /L %%i in (1,1,8) do ( set /a N=!RANDOM! %% 26 for %%n in (!N!) do set "USER=!USER!!=%%n!" )

for /f %%a in ('certutil -f -hashfile "%~f0" MD5') do set "HASH=%%a" set "PASS=%HASH:~0,16%"

echo user=!USER! password=!PASS!

endlocal
