@echo off
setlocal enabledelayedexpansion
cd /d "%~dp0"
mode con: cols=95 lines=45
title HYPERION CORE v10.0 - THE FINAL SHIELD

:init
if not exist "sys_p.dat" echo 1234 > "sys_p.dat"
set /p password=<"sys_p.dat"
set "password=%password: =%"

:menu
cls
color 0f
echo.
echo  HH   HH  YY   YY  PPPPPP   EEEEEEE  RRRRRR   IIIIIII   OOOOO   NN   NN
echo  HH   HH   YY YY   PP   PP  EE       RR   RR    III    OO   OO  NNN  NN
echo  HHHHHHH    YYY    PPPPPP   EEEEE    RRRRRR     III    OO   OO  NN N NN
echo  HH   HH    YYY    PP       EE       RR  RR     III    OO   OO  NN  NNN
echo  HH   HH    YYY    PP       EEEEEEE  RR   RR  IIIIIII   OOOOO   NN   NN
echo  __________________________________________________________________________________________
echo.
echo    STATUS: SHIELD ACTIVE ^| OPERATOR: %username% ^| VERSION: 10.0 - FINAL
echo  __________________________________________________________________________________________
echo.
echo    [1] LOCK STORAGE      [4] CHANGE PASSWORD   [7] NETWORK CHECK    [10] SYSTEM REPAIR
echo    [2] UNLOCK STORAGE    [5] SECRET NOTES      [8] THREAT SCANNER
echo    [3] SYSTEM AUDIT      [6] TASK TERMINATOR   [9] SYSTEM INFO
echo.
echo    [R] RESET SYSTEM      [X] EXIT
echo  __________________________________________________________________________________________
set /p "in= >> CMD: "

if /i "%in%"=="X" exit
if /i "%in%"=="R" goto confirm_reset
if "%in%"=="1" goto lock
if "%in%"=="2" goto auth
if "%in%"=="3" goto audit
if "%in%"=="4" goto chpass
if "%in%"=="5" goto notes
if "%in%"=="6" goto terminator
if "%in%"=="7" goto netcheck
if "%in%"=="8" goto scanner
if "%in%"=="9" goto sysinfo
if "%in%"=="10" goto repair
goto menu

:repair
cls
color 0b
echo ========================================================
echo                 DEEP SYSTEM REPAIR HUB
echo ========================================================
echo  [1] Flush DNS Cache (Fix Internet)
echo  [2] Check System Files (SFC Scan)
echo  [B] Back to Menu
echo.
set /p "r_in= >> "
if "%r_in%"=="1" ( ipconfig /flushdns )
if "%r_in%"=="2" ( sfc /verifyonly )
if /i "%r_in%"=="B" goto menu
pause & goto menu
Grande Nicolò! Metà dell'opera è fatta. Ora incolla questa seconda parte subito dopo la prima, nello stesso file del Blocco Note.

Assicurati che non ci siano righe vuote strane tra la fine della Parte 1 e l'inizio di questa.

PARTE 2 (Copia da qui sotto)
:sysinfo
cls
color 03
echo ========================================================
echo                 SYSTEM INFORMATION HUB
echo ========================================================
echo  OPERATING SYSTEM:
wmic os get Caption /value | find "="
echo.
echo  TOTAL RAM:
wmic ComputerSystem get TotalPhysicalMemory /value | find "="
echo.
echo  FREE RAM:
wmic OS get FreePhysicalMemory /value | find "="
echo.
echo  USER: %username%
echo  DATE: %date%  TIME: %time%
echo ========================================================
echo [%date% %time%] - INFO ACCESSED >> hyperion.log
pause
goto menu

:scanner
cls
color 0e
echo ========================================================
echo                HYPERION HEURISTIC SCANNER
echo ========================================================
echo  Scanning current directory for threats...
echo.
set "found=0"
for %%f in (*.bat *.cmd *.exe) do (
if not "%%f"=="%~nx0" (
echo  Checking: %%f...
findstr /i "del /f /q format reg add" "%%f" >nul 2>&1
if !errorlevel! equ 0 (
color 0c
echo  [!] ALERT: Suspicious commands found in %%f
set /a found+=1
)
)
)
echo.
echo  Scan Finished. Threats found: %found%
pause
goto menu

:netcheck
cls
color 0b
echo Checking connection...
ping 8.8.8.8 -n 1 > nul
if !errorlevel! equ 0 (echo [+] STATUS: ONLINE) else (echo [!] STATUS: OFFLINE)
ipconfig | findstr /i "IPv4"
pause
goto menu

:confirm_reset
cls
color 0c
echo !!! WARNING: SYSTEM RESET !!!
echo ARE YOU SURE? (Y/N)
set /p "conf= >> "
if /i "%conf%"=="Y" ( del sys_*.dat & del hyperion.log & exit )
goto menu

:lock
cls
if not exist "Vault" mkdir "Vault"
attrib +h +s +r "Vault"
echo [%date% %time%] - LOCK >> hyperion.log
echo [+] Vault PROTECTED.
pause & goto menu

:auth
cls
set /p "key= >> PASSWORD: "
if "%key%"=="%password%" (
attrib -h -s -r "Vault"
color 0a & echo [+] ACCESS GRANTED.
) else (
color 0c & echo [!] ACCESS DENIED.
)
pause & goto menu

:terminator
cls
color 0c
echo Enter process name to KILL (ex: notepad.exe):
set /p "task= >> "
taskkill /f /im %task%
pause & goto menu

:chpass
cls
set /p "o= >> OLD PASS: "
if "%o%"=="%password%" (
set /p "nw= >> NEW PASS: " & echo !nw! > "sys_p.dat" & set "password=!nw!"
attrib +h +s "sys_p.dat" & echo [+] PASSWORD UPDATED.
)
pause & goto menu

:notes
cls
echo [1] Read  [2] Write
set /p "n= >> "
if "%n%"=="1" (if exist "sys_n.dat" (type "sys_n.dat") else (echo Empty.)) else (set /p "m= >> Msg: " & echo !m! > "sys_n.dat" & attrib +h +s "sys_n.dat")
pause & goto menu

:audit
cls
echo --- SYSTEM AUDIT ---
if exist hyperion.log (type hyperion.log) else (echo No logs.)
pause & goto menu