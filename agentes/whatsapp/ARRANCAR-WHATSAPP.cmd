@echo off
title Agente WhatsApp - no cerrar
chcp 65001 >nul
cd /d "%~dp0bridge"
set WHATSAPP_BRIDGE_PORT=8791
set WEBHOOK_ENABLED=false
set WHATSAPP_DEVICE_NAME=Claude Agente
whatsapp-bridge.exe
echo.
echo El puente se ha detenido. Ejecuta este archivo otra vez para reconectar.
pause
