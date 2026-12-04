@echo off
title Sam & Bot - FINAL render (Granny Bot reel)
cd /d "%~dp0"
echo Getting the newest kit (3 parts, 44 MB)... & powershell -NoProfile -Command "foreach ($k in @('kit1.zip','kit2.zip','kit3.zip')) { try { Invoke-WebRequest -UseBasicParsing -Uri ('https://raw.githubusercontent.com/Danielyan99/bodybrainbot-medi/0d36cd139c5db280447715ac31614bd2553359e7/skits/2026-12-06-granny-bot/' + $k + '?v=' + (Get-Random)) -OutFile ('%~dp0' + $k) } catch { Write-Host ('Download failed for ' + $k + ', using the one already here.') } }"
echo Getting the newest cover and posting sheet... & powershell -NoProfile -Command "foreach ($f in @('granny-bot-cover.jpg','GRANNY-BOT-POSTING.md')) { try { Invoke-WebRequest -UseBasicParsing -Uri ('https://raw.githubusercontent.com/Danielyan99/bodybrainbot-medi/0d36cd139c5db280447715ac31614bd2553359e7/skits/2026-12-06-granny-bot/' + $f + '?v=' + (Get-Random)) -OutFile ('%~dp0..\' + $f) } catch { Write-Host ('Could not update ' + $f) } }"
for %%A in ("%~dp0kit1.zip") do echo kit1.zip size: %%~zA bytes (newest = 4391733)
for %%A in ("%~dp0kit2.zip") do echo kit2.zip size: %%~zA bytes (newest = 20020349)
for %%A in ("%~dp0kit3.zip") do echo kit3.zip size: %%~zA bytes (newest = 19702012)
if exist "%~dp0ov" rmdir /s /q "%~dp0ov"
echo Unpacking files... & powershell -NoProfile -Command "foreach ($k in @('kit1.zip','kit2.zip','kit3.zip')) { Expand-Archive -Force -LiteralPath ('%~dp0' + $k) -DestinationPath '%~dp0' }"
call :findblender
echo Using: %B%
echo If you see "render device -> CPU" below, close this window and tell Claude.
echo FINAL full-quality render (about 30-40 min, 64 samples + the text/effects layer). Do not close this window.
set BBB_PCT=100
set BBB_SAMPLES=64
set BBB_OUT=..\granny-bot-1080x1920.mp4
"%B%" -b -P "%~dp0make_skit.py"
if exist "%~dp0..\granny-bot-1080x1920.mp4" ( echo DONE & start "" "%~dp0..\granny-bot-1080x1920.mp4" ) else ( echo Something went wrong. Send Claude a photo of this window. )
pause
exit /b
:findblender
set "B="
for /d %%D in ("C:\Program Files\Blender Foundation\Blender*") do if exist "%%D\blender.exe" set "B=%%D\blender.exe"
if not defined B if exist "C:\Program Files (x86)\Steam\steamapps\common\Blender\blender.exe" set "B=C:\Program Files (x86)\Steam\steamapps\common\Blender\blender.exe"
if not defined B ( echo Could not find blender.exe & pause & exit )
exit /b
