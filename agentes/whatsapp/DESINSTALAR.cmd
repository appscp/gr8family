@echo off
echo Se detendra el puente y se borrara la copia local de mensajes, las reglas y el seguimiento.
echo Antes: movil ^> WhatsApp ^> Dispositivos vinculados ^> cerrar sesion de "Claude Agente".
set /p OK=Escribe SI para continuar: 
if /i not "%OK%"=="SI" exit /b
taskkill /im whatsapp-bridge.exe /f >nul 2>&1
del "%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup\Agente WhatsApp.lnk" >nul 2>&1
rmdir /s /q "%USERPROFILE%\AgenteWhatsApp"
echo Hecho.
pause
