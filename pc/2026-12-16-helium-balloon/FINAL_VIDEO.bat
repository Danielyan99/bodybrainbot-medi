@echo off
title Sam and Bot - FINAL render (helium balloon)
cd /d "%~dp0"
echo Unpacking the latest files...
copy /b /y kit.zip.part00+kit.zip.part01+kit.zip.part02+kit.zip.part03+kit.zip.part04+kit.zip.part05+kit.zip.part06+kit.zip.part07+kit.zip.part08+kit.zip.part09+kit.zip.part10 kit.zip >nul
powershell -NoProfile -Command "Expand-Archive -Force -LiteralPath '%~dp0kit.zip' -DestinationPath '%~dp0'"
call :findblender
echo Using: %B%
echo If you see "render device -> CPU" below, close this window and tell Claude.
echo FINAL full-quality render (about 20-30 min). Do not close this window.
set BBB_PCT=100
set BBB_SAMPLES=64
set BBB_OUT=..\helium-balloon-1080x1920.mp4
"%B%" -b -P "%~dp0make_skit.py"
if exist "%~dp0..\helium-balloon-1080x1920.mp4" ( echo DONE & start "" "%~dp0..\helium-balloon-1080x1920.mp4" ) else ( echo Something went wrong. Send Claude a photo of this window. )
pause
exit /b
:findblender
set "B="
for /d %%D in ("C:\Program Files\Blender Foundation\Blender*") do if exist "%%D\blender.exe" set "B=%%D\blender.exe"
if not defined B if exist "C:\Program Files (x86)\Steam\steamapps\common\Blender\blender.exe" set "B=C:\Program Files (x86)\Steam\steamapps\common\Blender\blender.exe"
if not defined B ( echo Could not find blender.exe & pause & exit )
exit /b
