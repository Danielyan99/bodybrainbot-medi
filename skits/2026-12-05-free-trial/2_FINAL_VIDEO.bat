@echo off
title Sam & Bot - FINAL render (Free Trial Ended reel)
cd /d "%~dp0"
echo Getting the newest kit.zip (16 MB)... & powershell -NoProfile -Command "try { Invoke-WebRequest -UseBasicParsing -Uri ('https://raw.githubusercontent.com/Danielyan99/bodybrainbot-medi/45cd15aeb6027158a8fd86adff99cd35ee9309d1/skits/2026-12-05-free-trial/kit.zip?v=' + (Get-Random)) -OutFile '%~dp0kit.zip' } catch { Write-Host 'Download failed, using the kit.zip already here.' }"
echo Getting the newest cover and posting sheet... & powershell -NoProfile -Command "foreach ($f in @('free-trial-cover.jpg','FREE-TRIAL-POSTING.md')) { try { Invoke-WebRequest -UseBasicParsing -Uri ('https://raw.githubusercontent.com/Danielyan99/bodybrainbot-medi/45cd15aeb6027158a8fd86adff99cd35ee9309d1/skits/2026-12-05-free-trial/' + $f + '?v=' + (Get-Random)) -OutFile ('%~dp0..\' + $f) } catch { Write-Host ('Could not update ' + $f) } }"
for %%A in ("%~dp0kit.zip") do echo kit.zip size: %%~zA bytes (newest = 15635637)
if exist "%~dp0ovl" rmdir /s /q "%~dp0ovl"
echo Unpacking files... & powershell -NoProfile -Command "Expand-Archive -Force -LiteralPath '%~dp0kit.zip' -DestinationPath '%~dp0'"
call :findblender
echo Using: %B%
echo If you see "render device -> CPU" below, close this window and tell Claude.
echo FINAL full-quality render (about 30-40 min, 64 samples + the text/effects layer). Do not close this window.
set BBB_PCT=100
set BBB_SAMPLES=64
set BBB_OUT=..\free-trial-1080x1920.mp4
"%B%" -b -P "%~dp0make_skit.py"
if exist "%~dp0..\free-trial-1080x1920.mp4" ( echo DONE & start "" "%~dp0..\free-trial-1080x1920.mp4" ) else ( echo Something went wrong. Send Claude a photo of this window. )
pause
exit /b
:findblender
set "B="
for /d %%D in ("C:\Program Files\Blender Foundation\Blender*") do if exist "%%D\blender.exe" set "B=%%D\blender.exe"
if not defined B if exist "C:\Program Files (x86)\Steam\steamapps\common\Blender\blender.exe" set "B=C:\Program Files (x86)\Steam\steamapps\common\Blender\blender.exe"
if not defined B ( echo Could not find blender.exe & pause & exit )
exit /b
