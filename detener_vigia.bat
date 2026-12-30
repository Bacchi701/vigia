@echo off
rem Cierra Vigia de forma ordenada (guarda el ultimo minuto del historial).
cd /d "%~dp0"
set "EXE=vigia.exe"
if not exist "%EXE%" set "EXE=target\release\vigia.exe"
if not exist "%EXE%" (
  echo Vigia no esta compilado.
  exit /b 0
)
"%~dp0%EXE%" --detener
