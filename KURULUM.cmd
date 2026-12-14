@echo off
setlocal
cd /d "%~dp0"
where flutter >nul 2>nul
if errorlevel 1 (
  echo Flutter PATH bulunamadi. Flutter SDK yolunu PATH'e ekleyin.
  pause
  exit /b 1
)
if not exist android\app\src\main\AndroidManifest.xml (
  call flutter create --platforms=android,ios,windows --project-name novashop --org com.novashop .
  if errorlevel 1 goto fail
)
call flutter pub get
if errorlevel 1 goto fail
call flutter analyze
if errorlevel 1 goto fail
call flutter test
if errorlevel 1 goto fail
echo Kurulum tamamlandi. Cihazlari gormek icin flutter devices komutunu kullanin.
pause
exit /b 0
:fail
echo Kurulum veya test basarisiz. Yukaridaki hata mesajini kontrol edin.
pause
exit /b 1
