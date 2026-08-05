@echo off
echo Building POE Auto Loot EXE...
echo.
echo You need AutoHotkey installed and Ahk2Exe available.
echo Download AutoHotkey: https://www.autohotkey.com/
echo.
echo Compiling...
"C:\Program Files\AutoHotkey\Ahk2Exe\Ahk2Exe.exe" ^
  /in "src/POE_Loot.ahk" ^
  /out "POE_Loot.exe" ^
  /icon "src\POE_Loot.ico" ^
  /single /unicode /compress /bininclude "itemfilter\*.filter"
echo.
echo Done! Check POE_Loot.exe in this directory.
echo Run as Administrator for game input to work.
pause
