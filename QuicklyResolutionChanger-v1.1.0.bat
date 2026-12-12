@echo off
title Quickly Resolution Changer v1.1.0 (4:3 / 16:10 / Auto-Game)
mode con: cols=65 lines=32
color 0B

:: Create clean data folder in LocalAppData
set "DATA_DIR=%LOCALAPPDATA%\QuicklyResolutionChanger"
if not exist "%DATA_DIR%" mkdir "%DATA_DIR%" 2>nul
set "GAMES_FILE=%DATA_DIR%\games.txt"

:: Save true physical resolution ignoring Windows DPI scaling
for /f "tokens=1,2" %%a in ('powershell -NoProfile -ExecutionPolicy Bypass -Command "Add-Type -TypeDefinition 'using System; using System.Runtime.InteropServices; public class G { [StructLayout(LayoutKind.Sequential)] public struct M { [MarshalAs(UnmanagedType.ByValTStr, SizeConst=32)] public string dmDeviceName; public short dmSpecVersion, dmDriverVersion, dmSize, dmDriverExtra; public int dmFields, dmPositionX, dmPositionY, dmDisplayOrientation, dmDisplayFixedOutput; public short dmColor, dmDuplex, dmYResolution, dmTTOption, dmCollate; [MarshalAs(UnmanagedType.ByValTStr, SizeConst=32)] public string dmFormName; public short dmLogPixels; public int dmBitsPerPel, dmPelsWidth, dmPelsHeight, dmDisplayFlags, dmDisplayFrequency; } [DllImport(\"user32.dll\")] public static extern bool EnumDisplaySettings(string d, int m, ref M dev); public static void P() { M m = new M(); m.dmSize = (short)Marshal.SizeOf(typeof(M)); if(EnumDisplaySettings(null, -1, ref m)) Console.WriteLine(m.dmPelsWidth + \" \" + m.dmPelsHeight); } }'; [G]::P()"') do (
    set ORIG_W=%%a
    set ORIG_H=%%b
)

:MENU
cls
echo ===============================================================
echo                   QUICKLY RESOLUTION CHANGER
echo                             ronexx
echo ===============================================================
echo.
echo   [ FullHD Monitor Presets (1080p) ]
echo     1. 1280 x 1024  (5:4)
echo     2. 1280 x 960   (4:3)
echo     3. 1400 x 1050  (4:3)
echo     4. 1680 x 1050  (16:10)
echo     5. 1920 x 1080  (16:9)
echo.
echo   [ 2K / QHD Monitor Presets (1440p) ]
echo     6. 1600 x 1200  (4:3)
echo     7. 1920 x 1440  (4:3)
echo     8. 1920 x 1200  (16:10)
echo     9. 2560 x 1440  (16:9)
echo.
echo   [ Other ]
echo     0. Custom Resolution (Enter manually)
echo     E. Exit
echo.
echo ===============================================================
set /p choice="Select an option and press Enter: "

if "%choice%"=="1" (set W=1280& set H=1024& goto GAME_MENU)
if "%choice%"=="2" (set W=1280& set H=960& goto GAME_MENU)
if "%choice%"=="3" (set W=1400& set H=1050& goto GAME_MENU)
if "%choice%"=="4" (set W=1680& set H=1050& goto GAME_MENU)
if "%choice%"=="5" (set W=1920& set H=1080& set GAME_PROC=NONE& goto APPLY)
if "%choice%"=="6" (set W=1600& set H=1200& goto GAME_MENU)
if "%choice%"=="7" (set W=1920& set H=1440& goto GAME_MENU)
if "%choice%"=="8" (set W=1920& set H=1200& goto GAME_MENU)
if "%choice%"=="9" (set W=2560& set H=1440& set GAME_PROC=NONE& goto APPLY)
if "%choice%"=="0" goto CUSTOM
if /i "%choice%"=="E" exit

echo Invalid choice! Try again.
timeout /t 2 >nul
goto MENU

:CUSTOM
cls
echo ===============================================================
echo                     CUSTOM RESOLUTION
echo ===============================================================
echo.
set /p W="Enter Width (e.g. 1440): "
set /p H="Enter Height (e.g. 1080): "
goto GAME_MENU

:GAME_MENU
setlocal EnableDelayedExpansion
cls
echo ===============================================================
echo                  AUTO-LAUNCH GAME (OPTIONAL)
echo ===============================================================
echo.
echo   Selected Resolution: !W! x !H!
echo   Original Resolution: !ORIG_W! x !ORIG_H! (Will restore on exit)
echo.
echo   [ Choose a game to launch ]
echo     1. Just change resolution (No game launch)
echo     2. Counter-Strike 2 (Steam)

set IDX=2
if exist "!GAMES_FILE!" (
    for /f "usebackq tokens=1,2 delims=|" %%A in ("!GAMES_FILE!") do (
        set /a IDX+=1
        set "SAVED_NAME_!IDX!=%%A"
        set "SAVED_PATH_!IDX!=%%B"
        echo     !IDX!. %%A
    )
)

echo.
echo   [ Manage Games ]
echo     A. Add a new game (Saves to list)
if !IDX! GTR 2 echo     C. Clear saved games list
echo     B. Back to Main Menu
echo.
echo ===============================================================
set /p gchoice="Select an option and press Enter: "

if "!gchoice!"=="1" (endlocal & set "GAME_PROC=NONE" & goto APPLY)
if "!gchoice!"=="2" (endlocal & set "GAME_CMD=start "" "steam://rungameid/730"" & set "GAME_PROC=cs2.exe" & goto APPLY)
if /i "!gchoice!"=="A" (endlocal & goto ADD_GAME)
if /i "!gchoice!"=="C" (
    if exist "!GAMES_FILE!" del "!GAMES_FILE!"
    echo Saved games list cleared!
    timeout /t 2 >nul
    endlocal
    goto GAME_MENU
)
if /i "!gchoice!"=="B" (endlocal & goto MENU)

if defined SAVED_PATH_!gchoice! (
    for %%I in (!gchoice!) do set "TMP_PATH=!SAVED_PATH_%%I!"
    for %%F in ("!TMP_PATH!") do set "TMP_PROC=%%~nxF"
    for /f "delims=" %%P in ("!TMP_PATH!") do (
        for /f "delims=" %%N in ("!TMP_PROC!") do (
            endlocal
            set "GAME_PATH=%%P"
            set "GAME_PROC=%%N"
            set "GAME_CMD=start "" "%%P""
            goto APPLY
        )
    )
)

echo Invalid choice! Try again.
timeout /t 2 >nul
endlocal
goto GAME_MENU

:ADD_GAME
cls
echo ===============================================================
echo                       ADD A NEW GAME
echo ===============================================================
echo.
echo Tip: Drag and drop the game's .exe or Desktop shortcut (.lnk) here!
echo.
set /p NEW_PATH="Enter full path: "
set "NEW_PATH=%NEW_PATH:"=%"

if /i "%NEW_PATH:~-4%"==".lnk" (
    for /f "delims=" %%I in ('powershell -NoProfile -Command "(New-Object -ComObject WScript.Shell).CreateShortcut('%NEW_PATH%').TargetPath"') do set "NEW_PATH=%%I"
)

if not exist "%NEW_PATH%" (
    echo.
    echo Error: File not found! Try again.
    timeout /t 2 >nul
    goto ADD_GAME
)

for %%F in ("%NEW_PATH%") do set "DEFAULT_NAME=%%~nF"
echo.
set /p NEW_NAME="Enter display name (or press Enter for '%DEFAULT_NAME%'): "
if "%NEW_NAME%"=="" set "NEW_NAME=%DEFAULT_NAME%"

echo %NEW_NAME%^|%NEW_PATH%>>"%GAMES_FILE%"
echo.
echo Saved "%NEW_NAME%" to your list!
timeout /t 2 >nul
goto GAME_MENU

:APPLY
echo.
echo Applying %W%x%H%...
call :SET_RES %W% %H%

if "%GAME_PROC%"=="NONE" (
    timeout /t 2 >nul
    goto MENU
)

echo Launching game...
%GAME_CMD%
set WAIT_COUNT=0

:WAIT_START
cls
echo ===============================================================
echo                  WAITING FOR GAME TO START...
echo ===============================================================
echo.
echo   Process: %GAME_PROC%
echo   Please wait while Steam / Launcher opens the game...
echo.
echo ===============================================================
tasklist /FI "IMAGENAME eq %GAME_PROC%" 2>NUL | find /I /N "%GAME_PROC%">NUL
if "%ERRORLEVEL%"=="0" goto WAIT_LOOP

set /a WAIT_COUNT+=1
if %WAIT_COUNT% GEQ 60 (
    echo Game did not start within 2 minutes. Restoring resolution...
    call :SET_RES %ORIG_W% %ORIG_H%
    timeout /t 3 >nul
    goto MENU
)
timeout /t 2 /nobreak >nul
goto WAIT_START

:WAIT_LOOP
cls
echo ===============================================================
echo                    GAME IS RUNNING...
echo ===============================================================
echo.
echo   Current Resolution: %W% x %H%
echo   Tracking Process:   %GAME_PROC%
echo.
echo   Do not close this window! Your screen will automatically
echo   restore to %ORIG_W% x %ORIG_H% when you exit the game.
echo.
echo ===============================================================
timeout /t 3 /nobreak >nul
tasklist /FI "IMAGENAME eq %GAME_PROC%" 2>NUL | find /I /N "%GAME_PROC%">NUL
if "%ERRORLEVEL%"=="0" goto WAIT_LOOP

echo.
echo Game closed! Restoring original resolution (%ORIG_W%x%ORIG_H%)...
call :SET_RES %ORIG_W% %ORIG_H%
timeout /t 2 >nul
goto MENU

:SET_RES
powershell -NoProfile -ExecutionPolicy Bypass -Command "Add-Type -TypeDefinition 'using System; using System.Runtime.InteropServices; public class D { [StructLayout(LayoutKind.Sequential)] public struct M { [MarshalAs(UnmanagedType.ByValTStr, SizeConst=32)] public string dmDeviceName; public short dmSpecVersion, dmDriverVersion, dmSize, dmDriverExtra; public int dmFields, dmPositionX, dmPositionY, dmDisplayOrientation, dmDisplayFixedOutput; public short dmColor, dmDuplex, dmYResolution, dmTTOption, dmCollate; [MarshalAs(UnmanagedType.ByValTStr, SizeConst=32)] public string dmFormName; public short dmLogPixels; public int dmBitsPerPel, dmPelsWidth, dmPelsHeight, dmDisplayFlags, dmDisplayFrequency; } [DllImport(\"user32.dll\")] public static extern bool EnumDisplaySettings(string d, int m, ref M dev); [DllImport(\"user32.dll\")] public static extern int ChangeDisplaySettings(ref M dev, int f); public static void S(int w, int h) { M m = new M(); m.dmSize = (short)Marshal.SizeOf(typeof(M)); if(EnumDisplaySettings(null, -1, ref m)) { m.dmFields = 0x80000 | 0x100000; m.dmPelsWidth = w; m.dmPelsHeight = h; int res = ChangeDisplaySettings(ref m, 0); if(res != 0) { Console.WriteLine(\"Error: Resolution not supported by your monitor!\"); } else { Console.WriteLine(\"Success!\"); } } } }'; [D]::S(%1, %2)"
exit /b
