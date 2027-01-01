# Agente de WhatsApp (ordenador de José)

Puente local [verygoodplugins/whatsapp-mcp](https://github.com/verygoodplugins/whatsapp-mcp)
v0.9.0 (MIT) y un agente de Claude con lectura libre y envío con aprobación.

- `empaquetar.sh`: compila el puente para Windows y genera el ZIP (Go y mingw-w64).
- `INSTALAR.cmd`: instala en `%USERPROFILE%\AgenteWhatsApp`, sin permisos de administrador.
- `agente/`: carpeta que se abre en Claude Desktop > Code.

Usa el protocolo de WhatsApp Web sin autorización de Meta: hay riesgo de bloqueo de la cuenta.
Los mensajes se guardan **sin cifrar** en `motor\bridge\store`; conviene tener BitLocker activo.
Nunca subir esa carpeta al repositorio ni a OneDrive.

Estado: el puente compila y el instalador se ha probado con PowerShell 7 en Linux
(`-SoloPreparar`). Pendiente de probar en Windows: arranque, QR, lectura y envío.
