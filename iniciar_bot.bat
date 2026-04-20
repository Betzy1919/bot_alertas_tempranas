@echo off
:: ============================================================
:: SCRIPT DE INICIO AUTOMÁTICO - BOT ALERTAS TEMPRANAS TELEGRAM
:: ============================================================

:: Directorio raíz del proyecto
set "PROJECT_DIR=c:\Users\betzy\Desktop\htdocs\ALERTAS TEMPRANAS TELEGRAM"

:: Esperar 15 segundos para que PostgreSQL termine de iniciar
timeout /t 15 /nobreak > nul

:: Cambiar al directorio del proyecto
cd /d "%PROJECT_DIR%"

:: Activar el entorno virtual
call "%PROJECT_DIR%\venv\Scripts\activate.bat"

:: Iniciar el bot con Python del venv
echo [%date% %time%] Iniciando bot Alertas Tempranas... >> "%PROJECT_DIR%\bot_startup.log"
python "%PROJECT_DIR%\alertas_tempranas_telegram.py" >> "%PROJECT_DIR%\bot_startup.log" 2>&1

echo [%date% %time%] Bot detenido. >> "%PROJECT_DIR%\bot_startup.log"
