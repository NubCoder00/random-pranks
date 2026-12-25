::Just click the file.
@echo off
color 0a
start /b cmd /c "for /l %%i in (1,1,120) do @echo %random% %random% %random% %random% %random% %random%"
timeout /t 4 /nobreak >nul
cls
curl ascii.live/rick
