@echo off
cd /d "%~dp0"
call flutter devices
call flutter run -d emulator-5554
pause