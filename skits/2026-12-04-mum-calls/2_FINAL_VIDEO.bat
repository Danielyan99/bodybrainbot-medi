@echo off
title Sam & Bot - FINAL render (Mum Calls reel)
cd /d "%~dp0"
echo Getting the newest kit.zip (11 MB)... & powershell -NoProfile -Command "try { Invoke-WebRequest -UseBasicParsing -Uri ('https://raw.githubusercontent.com/Danielyan99/bodybrainbot-medi/547cad621cc69dbbfd8c9985d0a158a5247a6bcf/skits/2026-12-04-mum-calls/kit.zip?v=' + (Get-Random)) -OutFile '%~dp0kit.zip' } catch { Write-Host 'Download failed, using the kit.zip already here.' }"
echo Getting the newest cover and posting sheet... & powershell -NoProfile -Command "foreach ($f in @('mum-calls-cover.jpg','MUM-CALLS-POSTING.md')) { try { Invoke-WebRequest -UseBasicParsing -Uri ('https://raw.githubusercontent.com/Danielyan99/bodybrainbot-medi/547cad621cc69dbbfd8c9985d0a158a5247a6bcf/skits/2026-12-04-mum-calls/' + $f + '?v=' + (Get-Random)) -OutFile ('%~dp0..\' + $f) } catch { Write-Host ('Could not update ' + $f) } }"
for %%A in ("%~dp0kit.zip") do echo kit.zip size: %%~zA bytes (newest = 11220284)
if exist "%~dp0ov" rmdir /s /q "%~dp0ov"
echo Unpacking files... & powershell -NoProfile -Command "Expand-Archive -Force -LiteralPath '%~dp0kit.zip' -DestinationPath '%~dp0'"
call :findblender
echo Using: %B%
echo If you see "render device -> CPU" below, close this window and tell Claude.
echo FINAL full-quality render (about 30-40 min, 64 samples + the text/effects layer). Do not close this window.
set BBB_PCT=100
set BBB_SAMPLES=64
set BBB_OUT=..\mum-calls-1080x1920.mp4
"%B%" -b -P "%~dp0make_skit.py"
if exist "%~dp0..\mum-calls-1080x1920.mp4" ( echo DONE & start "" "%~dp0..\mum-calls-1080x1920.mp4" ) else ( echo Something went wrong. Send Claude a photo of this window. )
pause
exit /b
:findblender
set "B="
for /d %%D in ("C:\Program Files\Blender Foundation\Blender*") do if exist "%%D\blender.exe" set "B=%%D\blender.exe"
if not defined B if exist "C:\Program Files (x86)\Steam\steamapps\common\Blender\blender.exe" set "B=C:\Program Files (x86)\Steam\steamapps\common\Blender\blender.exe"
if not defined B ( echo Could not find blender.exe & pause & exit )
exit /b
