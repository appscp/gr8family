---
name: whatsapp
description: Revisa el WhatsApp de José, actualiza los pendientes y prepara respuestas para su visto bueno. Usar cuando pida "revisa WhatsApp", "qué tengo pendiente", "contesta a…" o cuando lo lance la tarea programada.
---

# Revisar

1. Lee `reglas.md` y `seguimiento/pendientes.md` (ahí está la última revisión).
2. `list_chats` con `limit` 200. Quédate con los chats con mensajes posteriores a la última
   revisión; si es la primera, los de los últimos 3 días. Descarta los excluidos en `reglas.md`
   sin abrirlos.
3. Abre cada chat con `list_messages` (`chat_jid`, `after`, `include_context` false). Si hay
   una imagen necesaria para entenderlo, usa `view_media`. Las notas de voz no se transcriben:
   di que hay una y de quién.
4. En grupos, recoge solo lo que mencione a José, le pida algo o afecte a una obra, plazo o
   incidencia.
5. Si José ya contestó desde el móvil, cierra el pendiente.
6. Actualiza `seguimiento/pendientes.md`: fecha y hora de la revisión (la del mensaje más
   reciente leído) y una fila por asunto. Resume; no copies conversaciones enteras.

Si las herramientas `whatsapp` fallan, o el mensaje más reciente tiene más de un día, dilo:
probablemente la ventana «Agente WhatsApp» está cerrada o hay que volver a escanear el QR.
No digas que no hay novedades.

# Informar

Omite los apartados vacíos. Si no hay nada nuevo, responde solo «Sin novedad en WhatsApp».

- **Urgente**
- **Decide tú**
- **Respuestas preparadas**: numeradas, con destinatario, a qué responde y texto exacto.
- **Esperas respuesta de**: quién, qué y desde cuándo.

Termina preguntando qué números envía.

# Responder

Solo cuando José lo apruebe en la conversación («envía 1 y 3», «a la 2 pon…»). En una tarea
programada no envíes nada: deja las respuestas preparadas en el informe.

1. Comprueba con `list_messages` que no ha llegado nada nuevo ni ha contestado él entretanto.
   Si ha cambiado algo, enséñaselo antes de enviar.
2. Usa el `jid` del chat, no un nombre. Si hay dos contactos parecidos, pregunta.
3. `send_message` con el texto aprobado, sin cambios y una sola vez. Si da error, dilo y no
   lo repitas sin comprobar antes si salió.
4. Actualiza el pendiente.

No hagas envíos masivos ni escribas primero a desconocidos: WhatsApp puede bloquear la cuenta.
