@echo off
title Quickly Resolution Changer (4:3 / 16:10 / Native)
mode con: cols=65 lines=31
color 0B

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

if "%choice%"=="1" (set W=1280& set H=1024& goto APPLY)
if "%choice%"=="2" (set W=1280& set H=960& goto APPLY)
if "%choice%"=="3" (set W=1400& set H=1050& goto APPLY)
if "%choice%"=="4" (set W=1680& set H=1050& goto APPLY)
if "%choice%"=="5" (set W=1920& set H=1080& goto APPLY)
if "%choice%"=="6" (set W=1600& set H=1200& goto APPLY)
if "%choice%"=="7" (set W=1920& set H=1440& goto APPLY)
if "%choice%"=="8" (set W=1920& set H=1200& goto APPLY)
if "%choice%"=="9" (set W=2560& set H=1440& goto APPLY)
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
goto APPLY

:APPLY
echo.
echo Applying %W%x%H%...
powershell -NoProfile -ExecutionPolicy Bypass -Command "Add-Type -TypeDefinition 'using System; using System.Runtime.InteropServices; public class D { [StructLayout(LayoutKind.Sequential)] public struct M { [MarshalAs(UnmanagedType.ByValTStr, SizeConst=32)] public string dmDeviceName; public short dmSpecVersion, dmDriverVersion, dmSize, dmDriverExtra; public int dmFields, dmPositionX, dmPositionY, dmDisplayOrientation, dmDisplayFixedOutput; public short dmColor, dmDuplex, dmYResolution, dmTTOption, dmCollate; [MarshalAs(UnmanagedType.ByValTStr, SizeConst=32)] public string dmFormName; public short dmLogPixels; public int dmBitsPerPel, dmPelsWidth, dmPelsHeight, dmDisplayFlags, dmDisplayFrequency; } [DllImport(\"user32.dll\")] public static extern bool EnumDisplaySettings(string d, int m, ref M dev); [DllImport(\"user32.dll\")] public static extern int ChangeDisplaySettings(ref M dev, int f); public static void S(int w, int h) { M m = new M(); m.dmSize = (short)Marshal.SizeOf(typeof(M)); if(EnumDisplaySettings(null, -1, ref m)) { m.dmFields = 0x80000 | 0x100000; m.dmPelsWidth = w; m.dmPelsHeight = h; int res = ChangeDisplaySettings(ref m, 0); if(res != 0) { Console.WriteLine(\"Error: Resolution not supported by your monitor!\"); } else { Console.WriteLine(\"Success!\"); } } } }'; [D]::S(%W%, %H%)"
echo.
timeout /t 2 >nul
goto MENU
