::download and open should run this. Press ctrl+c to end.
@echo off
setlocal EnableDelayedExpansion
color 0a
title THE MATRIX

:loop
set "line="
for /L %%i in (1,1,12) do (
    set /a "num=!random! %% 2"
    set "line=!line!!num! "
)
echo !line!!random!!random!!random!!random!
goto loop
