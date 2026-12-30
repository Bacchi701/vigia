@echo off
rem Inicia Vigia y abre el navegador. El ejecutable se guarda en esta carpeta,
rem fuera de target, para que "cargo clean" no lo borre.
cd /d "%~dp0"
rem Si hay una compilacion en target, se copia: asi llegan los cambios del codigo.
rem Si Vigia ya esta abierto, la copia falla sin consecuencias.
if exist "target\release\vigia.exe" copy /y "target\release\vigia.exe" "vigia.exe" >nul 2>&1
if not exist "vigia.exe" (
  echo Compilando Vigia. Puede tardar unos minutos...
  cargo build --release
  if errorlevel 1 (
    echo No se pudo compilar Vigia.
    pause
    exit /b 1
  )
  copy /y "target\release\vigia.exe" "vigia.exe" >nul
  if errorlevel 1 (
    echo No se pudo copiar vigia.exe.
    pause
    exit /b 1
  )
)
rem La ventana de Vigia queda minimizada; cerrarla tambien cierra Vigia.
start "Vigia" /min "%~dp0vigia.exe"
