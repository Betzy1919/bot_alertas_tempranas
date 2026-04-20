import logging
from dotenv import load_dotenv
import os
import warnings
import telegram 
from telegram.warnings import PTBUserWarning
from telegram import Update
import datetime

# Configurar logging a nivel WARNING para silenciar mensajes INFO
logging.basicConfig(level=logging.WARNING)
logging.getLogger("telegram.ext").setLevel(logging.WARNING)
logging.getLogger("httpx").setLevel(logging.WARNING)

from telegram.ext import (
    Application, CommandHandler, ConversationHandler,
    MessageHandler, filters, CallbackQueryHandler
)


# --- IMPORTS DE MÓDULOS REORGANIZADOS ---
from configuracion.constantes import (
    

    # --- CONSTANTES DE NAVEGACIÓN ---

    CALLBACK_INICIO,
    CALLBACK_FINALIZAR,
    CALLBACK_ANTERIOR,
    CALLBACK_ENVIAR_REPORTE,
    CALLBACK_MODIFICAR_REPORTE,
    CALLBACK_CANCELAR_REPORTE,

# Estados del ConversationHandler

    ESTADO_CEDULA,
    ESTADO_NIVEL,
    ESTADO_TIPO_REPORTE,
    ESTADO_TIPO_EVENTO,
    ESTADO_DESCRIPCION,
    ESTADO_RECURSOS,
    ESTADO_ACCIONES,
    ESTADO_VERIFICADO,
    ESTADO_VIOLENCIA,
    ESTADO_AMENAZA,
    ESTADO_OBSERVACIONES,
    ESTADO_ESPERANDO_MULTIMEDIA,

# Estados para flujo comunicacional

    ESTADO_TIPO_EVENTO_COMUNICACIONAL,
    ESTADO_DESCRIPCION_COMUNICACIONAL,
    ESTADO_TIPO_MEDIO,
    ESTADO_MEDIO_ESPECIFICO,
    ESTADO_CONTENIDO_DIFUNDIDO,
    ESTADO_AUDIENCIA_AFECTADA,
    ESTADO_FECHA_PUBLICACION,
# Estados para flujo operacional
    
    ESTADO_DESCRIPCION_EVENTO,
    ESTADO_ACCIONES_TOMADAS,

# Estados para alerta roja

    ESTADO_TIPO_EVENTO_TEXTO_ROJA,

# Estados especiales

    ESTADO_RESUMEN,
    ESTADO_MODIFICAR,
    ESTADO_REINICIAR,
    ESTADO_CONFIRMACION_MODIFICACION,
    ESTADO_VERDE_OP_DESC,
    ESTADO_VERDE_OP_ACCIONES,
    ESTADO_VERDE_OP_VERIFICACION,
    ESTADO_ACTORES_CLAVE,

# mensajes

    ESTADO_MENU_PRINCIPAL,
    ESTADO_MENSAJERIA_MENU, 
    ESTADO_MENSAJERIA_SELECCION, 
    ESTADO_MENSAJERIA_ESCRIBIR, 
    ESTADO_MENSAJERIA_FINAL,
    ESTADO_CONTACTOS_MENU, 
    ESTADO_CONTACTOS_VER, 
    ESTADO_CONTACTOS_AGREGAR,
    CALLBACK_OPCION_REPORTE, 
    CALLBACK_OPCION_MENSAJERIA, 
    CALLBACK_MENU_PRINCIPAL,
    CALLBACK_ENVIAR_MENSAJE, 
    CALLBACK_CONTACTOS, 
    CALLBACK_SELECCIONAR_TODOS,
    CALLBACK_VER_CONTACTOS, 
    CALLBACK_AGREGAR_CONTACTO,
    CALLBACK_VOLVER,
    CALLBACK_OTRO_MENSAJE,
    ESTADO_CONTACTO_MODIFICAR,
    ESTADO_CONTACTO_BORRAR,
    ESTADO_CONTACTOS_ACCIONES

)


from mensajeria.flujo_mensajeria import (
    menu_mensajeria, manejar_menu_mensajeria, manejar_seleccion_contactos,
    escribir_y_enviar, manejar_final_mensajeria,
    manejar_contactos_menu, agregar_contacto_handler, manejar_contactos_post_ver,
    modificar_contacto_handler,confirmar_borrado_contacto,manejar_contactos_acciones,
    navegar_anterior_mensajeria, manejar_callbacks_escribir, ir_al_inicio_y_limpiar,
    manejar_menu_principal_global
)

from handlers.resumen import (
    pasar_a_resumen,
    manejar_modificar_reporte,
    manejar_modificacion,
    manejar_confirmacion_modificacion,
    mostrar_resumen,
    continuar_a_resumen
)

from handlers.conversacion import (
    start, manejar_nivel,manejar_cedula,reintentar_cedula,manejar_tipo_reporte,manejar_tipo_evento,
    manejar_recursos,manejar_acciones,manejar_tipo_medio,manejar_tipo_evento_comunicacional, 
    manejar_medio_especifico,manejar_audiencia_afectada,
    manejar_violencia,manejar_amenaza,manejar_verificado,
    manejar_observaciones,manejar_observaciones,manejar_multimedia,cancelar,
    manejar_acciones_tomadas,continuar_multimedia, manejar_descripcion_evento, manejar_descripcion_comunicacional,
    manejar_actores_clave,manejar_verificacion_verde_op,manejar_contenido_difundido,manejar_tipo_evento_roja_comunicacional,
    manejar_tipo_evento_texto_roja, manejar_descripcion, manejar_fecha_manual,manejar_tipo_medio,manejar_datos_webapp, 
    manejar_menu_principal, cancelar_reporte, reiniciar_o_finalizar, manejar_desc_verde_op, preguntar_fecha_webapp


)

from navegacion.regresar import (
    anterior_desde_resumen,
    anterior_desde_multimedia,
    anterior_desde_observaciones,
    anterior_desde_verificado,
    anterior_desde_acciones_tomadas,
    anterior_desde_acciones,
    anterior_desde_contenido_difundido,
    anterior_desde_actores_clave,
    anterior_desde_descripcion,
    anterior_desde_descripcion_comunicacional,
    anterior_desde_tipo_evento,
    anterior_desde_tipo_evento_comunicacional,
    anterior_desde_tipo_reporte,
    anterior_desde_nivel,
    anterior_desde_violencia,
    anterior_desde_amenaza,
    anterior_desde_audiencia_afectada,
    anterior_desde_recursos_comprometidos,
    anterior_desde_tipo_medio,
    anterior_desde_medio_especifico
)


from handlers.utils import (
    obtener_conexion_db,confirmar_envio,
)



# Ignorar la advertencia específica de python-telegram-bot
warnings.filterwarnings("ignore", category=PTBUserWarning)
# Carga las variables de entorno desde el archivo .env
load_dotenv()
TOKEN = os.getenv("TELEGRAM_BOT_TOKEN", "TU_TOKEN_AQUI")

# --- NUEVO: Handler directo para WebApp con trazabilidad ---
async def handle_webapp(update: Update, context):
    data = update.message.web_app_data.data
    user = update.message.from_user.id
    timestamp = datetime.datetime.now().isoformat()

    # Guardar en log local
    with open("webapp_logs.txt", "a", encoding="utf-8") as f:
        f.write(f"{timestamp} | Usuario: {user} | Datos: {data}\n")

    await update.message.reply_text(f"✅ Recibí los datos: {data}")

async def handle_webapp(update, context):
    # Silenciar logs de WebApp
    await update.message.reply_text(f"✅ Recibí los datos: {update.message.web_app_data.data}")

# Handler global para Inicio
async def regresar_al_inicio(update: Update, context):
    """
    Botón INICIO - Handler global con prioridad:
    - Limpia todas las variables temporales del flujo actual
    - Resetea el historial de navegación
    - Vuelve al menú principal según permisos
    - Actualiza el estado del ConversationHandler
    - SIEMPRE funciona, independientemente del estado actual
    """
    # Usar la función centralizada para mantener consistencia
    return await ir_al_inicio_y_limpiar(update, context)

# Handler global para Finalizar (opcional, si quieres que funcione igual)
async def finalizar_conversacion(update: Update, context):
    from handlers.conversacion import cancelar
    return await cancelar(update, context)


def main() -> None:
    """Inicia el bot."""
    print("Bot iniciado. Esperando mensajes...")
    
    # Inicializar pool de conexiones
    from configuracion.inicializacion import inicializar_pool, liberar_conexion_db
    inicializar_pool()
    
    # Comprobamos la conexión a la base de datos para depuración
    conn = obtener_conexion_db()
    if conn:
        print("✅ Conexión a la base de datos exitosa. Pool de conexiones inicializado.")
        liberar_conexion_db(conn)
    else:
        print("❌ Error: No se pudo conectar a la base de datos. Por favor, revisa tus credenciales en el archivo .env.")

    application = Application.builder().token(TOKEN).build()

    # Manejador de cierre para Ctrl+C
    import signal
    import sys
    import datetime
    
    def signal_handler(sig, frame):
        timestamp = datetime.datetime.now().strftime("%Y-%m-%d %H:%M:%S")
        print(f"\nbot finalizado por usuario [{timestamp}]")
        sys.exit(0)
    
    signal.signal(signal.SIGINT, signal_handler)
    signal.signal(signal.SIGTERM, signal_handler)


# --- DEFINICIÓN DE HANDLERS DE NAVEGACIÓN UNIVERSAL (Añadir antes del conv_handler) ---

    conv_handler = ConversationHandler(
        entry_points=[
            CommandHandler("start", start),
            MessageHandler(filters.TEXT & ~filters.COMMAND, start),
            CallbackQueryHandler(reintentar_cedula, pattern="^reintentar_cedula$"),
            # Entry points para mensajería
            CallbackQueryHandler(menu_mensajeria, pattern=f"^{CALLBACK_OPCION_MENSAJERIA}$"),
            CallbackQueryHandler(manejar_menu_mensajeria, pattern=f"^{CALLBACK_ENVIAR_MENSAJE}|^{CALLBACK_CONTACTOS}$"),
        ],
        states={

            ESTADO_MENU_PRINCIPAL: [
            CallbackQueryHandler(manejar_menu_principal, pattern=rf"^{CALLBACK_OPCION_REPORTE}|{CALLBACK_OPCION_MENSAJERIA}|{CALLBACK_MENU_PRINCIPAL}$"),
            # Handler para botón Inicio - debe estar dentro del ConversationHandler para que funcione
            CallbackQueryHandler(regresar_al_inicio, pattern="^callback_inicio$"),
            ],
            
            ESTADO_MENSAJERIA_MENU: [
            CallbackQueryHandler(manejar_menu_mensajeria, pattern=rf"^{CALLBACK_ENVIAR_MENSAJE}|^{CALLBACK_CONTACTOS}|^{CALLBACK_MENU_PRINCIPAL}|^{CALLBACK_OPCION_MENSAJERIA}$"),
            # Handler para botón Inicio - debe estar dentro del ConversationHandler para que funcione
            CallbackQueryHandler(regresar_al_inicio, pattern="^callback_inicio$"),
            # Handler para botón Anterior
            CallbackQueryHandler(lambda u, c: navegar_anterior_mensajeria(u, c, ESTADO_MENSAJERIA_MENU), pattern="^callback_anterior$"),
            ],

            
            ESTADO_CEDULA: [
                MessageHandler(filters.TEXT & ~filters.COMMAND, manejar_cedula),
             ],
            ESTADO_NIVEL: [
                CallbackQueryHandler(manejar_nivel, pattern="^Verde|Amarilla|Naranja|Roja$"),
                CallbackQueryHandler(anterior_desde_nivel, pattern="^callback_anterior$"),
                CallbackQueryHandler(regresar_al_inicio, pattern="^callback_inicio$"),
            ],
            ESTADO_TIPO_REPORTE: [
                CallbackQueryHandler(anterior_desde_tipo_reporte, pattern="^callback_anterior$"),
                CallbackQueryHandler(regresar_al_inicio, pattern="^callback_inicio$"),
                CallbackQueryHandler(manejar_tipo_reporte, pattern="^operacional|comunicacional$"),
            ],
            # --- ESTADO DE DESCRIPCIÓN VERDE OPERACIONAL (ESPERA TEXTO Y NAVEGACIÓN) ---
            ESTADO_VERDE_OP_DESC: [
                CallbackQueryHandler(anterior_desde_descripcion, pattern="^callback_anterior$"),
                CallbackQueryHandler(regresar_al_inicio, pattern="^callback_inicio$"),
                MessageHandler(filters.TEXT & ~filters.COMMAND, manejar_desc_verde_op),
            ],

            # --- ESTADO DE ACCIONES TOMADAS VERDE OPERACIONAL (ESPERA TEXTO Y NAVEGACIÓN) ---
            ESTADO_VERDE_OP_ACCIONES: [
                CallbackQueryHandler(anterior_desde_acciones_tomadas, pattern="^callback_anterior$"),
                CallbackQueryHandler(regresar_al_inicio, pattern="^callback_inicio$"),
                MessageHandler(filters.TEXT & ~filters.COMMAND, manejar_acciones_tomadas),
            ],
            # Flujo de reporte operacional
            ESTADO_TIPO_EVENTO: [
                CallbackQueryHandler(anterior_desde_tipo_evento, pattern="^callback_anterior$"),
                CallbackQueryHandler(regresar_al_inicio, pattern="^callback_inicio$"),
                CallbackQueryHandler(manejar_tipo_evento),
                MessageHandler(filters.TEXT & ~filters.COMMAND, manejar_tipo_evento),
            ],
        

            ESTADO_TIPO_EVENTO_COMUNICACIONAL: [
                CallbackQueryHandler(anterior_desde_tipo_evento_comunicacional, pattern="^callback_anterior$"),
                CallbackQueryHandler(regresar_al_inicio, pattern="^callback_inicio$"),
                CallbackQueryHandler(manejar_tipo_evento_comunicacional),
                MessageHandler(filters.TEXT & ~filters.COMMAND, manejar_tipo_evento_comunicacional),
            ],
            ESTADO_DESCRIPCION: [
            # IMPORTANTE: Para nivel ROJA, ambos tipos usan manejar_descripcion
            # Para otros niveles, también puede usar manejar_descripcion (maneja ambos casos)
            CallbackQueryHandler(anterior_desde_descripcion, pattern="^callback_anterior$"),
            CallbackQueryHandler(regresar_al_inicio, pattern="^callback_inicio$"),
            MessageHandler(filters.TEXT & ~filters.COMMAND, manejar_descripcion),
            ],
            ESTADO_DESCRIPCION_EVENTO: [
                CallbackQueryHandler(anterior_desde_descripcion, pattern="^callback_anterior$"),
                CallbackQueryHandler(regresar_al_inicio, pattern="^callback_inicio$"),
                MessageHandler(filters.TEXT & ~filters.COMMAND, manejar_descripcion_evento),
            ],

            ESTADO_RECURSOS: [
                CallbackQueryHandler(anterior_desde_recursos_comprometidos, pattern="^callback_anterior$"),
                CallbackQueryHandler(regresar_al_inicio, pattern="^callback_inicio$"),
                MessageHandler(filters.TEXT & ~filters.COMMAND, manejar_recursos),
            ],
            ESTADO_ACCIONES: [
                CallbackQueryHandler(anterior_desde_acciones, pattern="^callback_anterior$"),
                CallbackQueryHandler(regresar_al_inicio, pattern="^callback_inicio$"),
                MessageHandler(filters.TEXT & ~filters.COMMAND, manejar_acciones),
            ],
            ESTADO_VERDE_OP_VERIFICACION: [
                CallbackQueryHandler(manejar_verificacion_verde_op, pattern="^si_verificado|no_verificado"),
                CallbackQueryHandler(anterior_desde_verificado, pattern="^callback_anterior$"),
                CallbackQueryHandler(regresar_al_inicio, pattern="^callback_inicio$"),
            ],
           
            # Flujo de reporte comunicacional
            ESTADO_CONTENIDO_DIFUNDIDO: [
                CallbackQueryHandler(anterior_desde_contenido_difundido, pattern="^callback_anterior$"),
                CallbackQueryHandler(regresar_al_inicio, pattern="^callback_inicio$"),
                MessageHandler(filters.TEXT & ~filters.COMMAND, manejar_contenido_difundido),
            ],
            ESTADO_DESCRIPCION_COMUNICACIONAL: [
                CallbackQueryHandler(anterior_desde_descripcion_comunicacional, pattern="^callback_anterior$"),
                CallbackQueryHandler(regresar_al_inicio, pattern="^callback_inicio$"),
                MessageHandler(filters.TEXT & ~filters.COMMAND, manejar_descripcion_comunicacional),
            ],
            ESTADO_TIPO_MEDIO: [
                CallbackQueryHandler(manejar_tipo_medio, pattern="^red_social|prensa|radio|television$"),
                CallbackQueryHandler(anterior_desde_tipo_medio, pattern="^callback_anterior$"),
                CallbackQueryHandler(regresar_al_inicio, pattern="^callback_inicio$"),
            ],
            ESTADO_MEDIO_ESPECIFICO: [
                CallbackQueryHandler(anterior_desde_medio_especifico, pattern="^callback_anterior$"),
                CallbackQueryHandler(regresar_al_inicio, pattern="^callback_inicio$"),
                MessageHandler(filters.TEXT & ~filters.COMMAND, manejar_medio_especifico),
                CallbackQueryHandler(manejar_medio_especifico),
            ],              
           
            ESTADO_FECHA_PUBLICACION: [
                # 🔑 CLAVE 2: Nuevo manejador para los datos de la WebApp
                MessageHandler(filters.StatusUpdate.WEB_APP_DATA, manejar_datos_webapp), 
                
                # Mantener el manejador de texto manual por si acaso
                MessageHandler(filters.TEXT & ~filters.COMMAND, manejar_fecha_manual),
                CallbackQueryHandler(anterior_desde_nivel, pattern="^callback_anterior$"),
                CallbackQueryHandler(regresar_al_inicio, pattern="^callback_inicio$"),
            ],
            ESTADO_ACTORES_CLAVE: [
                CallbackQueryHandler(anterior_desde_actores_clave, pattern="^callback_anterior$"),
                CallbackQueryHandler(regresar_al_inicio, pattern="^callback_inicio$"),
                MessageHandler(filters.TEXT & ~filters.COMMAND, manejar_actores_clave),
            ],
            ESTADO_AUDIENCIA_AFECTADA: [
                MessageHandler(filters.TEXT & ~filters.COMMAND, manejar_audiencia_afectada),
                CallbackQueryHandler(anterior_desde_audiencia_afectada, pattern="^callback_anterior$"),
                CallbackQueryHandler(regresar_al_inicio, pattern="^callback_inicio$"),
            ],
            
            
            # Nuevo estado para la alerta roja
            # IMPORTANTE: Para nivel ROJA, ambos tipos (comunicacional y operacional) usan el mismo handler
            ESTADO_TIPO_EVENTO_TEXTO_ROJA: [
                MessageHandler(filters.TEXT & ~filters.COMMAND, manejar_tipo_evento_texto_roja),
                CallbackQueryHandler(anterior_desde_tipo_evento_comunicacional, pattern="^callback_anterior$"),
                CallbackQueryHandler(regresar_al_inicio, pattern="^callback_inicio$"),
            ],

            # Flujo compartido
            ESTADO_VIOLENCIA: [
                CallbackQueryHandler(manejar_violencia, pattern="^si|no$"),
                CallbackQueryHandler(anterior_desde_violencia, pattern="^callback_anterior$"),
                CallbackQueryHandler(regresar_al_inicio, pattern="^callback_inicio$"),
            ],
            ESTADO_AMENAZA: [
                CallbackQueryHandler(manejar_amenaza, pattern="^si|no$"),
                CallbackQueryHandler(anterior_desde_amenaza, pattern="^callback_anterior$"),
                CallbackQueryHandler(regresar_al_inicio, pattern="^callback_inicio$"),
            ],
            ESTADO_VERIFICADO: [
                CallbackQueryHandler(manejar_verificado, pattern="^si|no$"),
                CallbackQueryHandler(anterior_desde_verificado, pattern="^callback_anterior$"),
                CallbackQueryHandler(regresar_al_inicio, pattern="^callback_inicio$"),
            ],
            ESTADO_OBSERVACIONES: [
                MessageHandler(filters.TEXT & ~filters.COMMAND, manejar_observaciones),
                CallbackQueryHandler(manejar_observaciones, pattern="^no_observaciones$"),
                CallbackQueryHandler(anterior_desde_observaciones, pattern="^callback_anterior$"),
                CallbackQueryHandler(regresar_al_inicio, pattern="^callback_inicio$"),
            ],
            ESTADO_ACCIONES_TOMADAS: [
                CallbackQueryHandler(anterior_desde_acciones_tomadas, pattern="^callback_anterior$"),
                CallbackQueryHandler(regresar_al_inicio, pattern="^callback_inicio$"),
                MessageHandler(filters.TEXT & ~filters.COMMAND, manejar_acciones_tomadas),
            ],
            # Estado compartido para multimedia y resumen
            ESTADO_ESPERANDO_MULTIMEDIA: [
                MessageHandler(filters.ALL, manejar_multimedia),
                CallbackQueryHandler(pasar_a_resumen, pattern="^continuar_sin_multimedia$"),
                CallbackQueryHandler(continuar_multimedia, pattern="^continuar_multimedia$"),
                CallbackQueryHandler(anterior_desde_multimedia, pattern="^callback_anterior$"),
                CallbackQueryHandler(regresar_al_inicio, pattern="^callback_inicio$"),
            ],
            ESTADO_RESUMEN: [
                CallbackQueryHandler(confirmar_envio, pattern="^enviar_reporte$"),
                CallbackQueryHandler(manejar_modificar_reporte, pattern="^modificar_reporte$"),
                CallbackQueryHandler(anterior_desde_resumen, pattern="^callback_anterior$"),
                CallbackQueryHandler(regresar_al_inicio, pattern="^callback_inicio$"),
            ],
            ESTADO_REINICIAR: [
                CallbackQueryHandler(reiniciar_o_finalizar, pattern="^generar_otro_reporte|volver_menu_principal|finalizar_conversacion|si_otro_reporte|no_otro_reporte$"),
                    ],
            
            # --- Corrección para el flujo de modificación ---
            ESTADO_MODIFICAR: [
                # Este manejador dirigirá a la función que pide el nuevo valor
                CallbackQueryHandler(manejar_modificacion, pattern="^mod_.*$"),
                CallbackQueryHandler(continuar_a_resumen, pattern='^continuar_a_resumen$'),
                CallbackQueryHandler(lambda u, c: navegar_anterior_mensajeria(u, c, ESTADO_MENSAJERIA_MENU), pattern="^callback_anterior$"),
                CallbackQueryHandler(regresar_al_inicio, pattern="^callback_inicio$"),
                ],
            # Estado de confirmación (no necesita cambios)
            ESTADO_CONFIRMACION_MODIFICACION: [
                CallbackQueryHandler(manejar_confirmacion_modificacion, pattern="^seguir_modificando$"),
                CallbackQueryHandler(manejar_confirmacion_modificacion, pattern="^continuar_a_resumen$"),
            ],
            ESTADO_MENSAJERIA_SELECCION: [
            CallbackQueryHandler(manejar_seleccion_contactos, pattern="^seleccionar_todos$|^contacto_\\d+(:\\d+)?$|^pagina_\\d+$|^continuar$|^callback_anterior$|^callback_inicio$|^callback_finalizar$"),
            ],
            ESTADO_MENSAJERIA_ESCRIBIR: [
                MessageHandler(filters.TEXT & ~filters.COMMAND, escribir_y_enviar),
                # Handler para callbacks de navegación en escribir mensaje
                CallbackQueryHandler(manejar_callbacks_escribir),
                ],
       
            ESTADO_MENSAJERIA_FINAL: [
                # En el estado final de mensajería aceptamos:
                # - CALLBACK_OTRO_MENSAJE  -> volver a seleccionar contactos
                # - CALLBACK_OPCION_MENSAJERIA -> ir al menú de mensajería
                # - finalizar -> terminar flujo
                CallbackQueryHandler(
                    manejar_final_mensajeria,
                    pattern=rf"^{CALLBACK_OTRO_MENSAJE}$|^{CALLBACK_OPCION_MENSAJERIA}$|^finalizar$",
                ),
            ],

            # --- Contactos ---
            ESTADO_CONTACTOS_MENU: [
            CallbackQueryHandler(manejar_contactos_menu, pattern=rf"^{CALLBACK_VER_CONTACTOS}|{CALLBACK_AGREGAR_CONTACTO}|{CALLBACK_OPCION_MENSAJERIA}$"),
            CallbackQueryHandler(manejar_contactos_menu, pattern="^otro_contacto$"),
            CallbackQueryHandler(manejar_contactos_menu, pattern=r"^pagina_\d+$"),  # Manejar navegación de páginas
            # Handler específico para botón Anterior en contactos
            CallbackQueryHandler(lambda u, c: navegar_anterior_mensajeria(u, c, ESTADO_CONTACTOS_MENU), pattern="^callback_anterior$"),
            CallbackQueryHandler(regresar_al_inicio, pattern="^callback_inicio$"),
              ],
            ESTADO_CONTACTOS_VER: [
            CallbackQueryHandler(manejar_contactos_post_ver, pattern=rf"^contacto_\d+$"),
            CallbackQueryHandler(manejar_contactos_menu, pattern=r"^pagina_\d+$"),  # Manejar navegación de páginas (Anterior/Siguiente)
            CallbackQueryHandler(manejar_contactos_menu, pattern=r"^volver_menu_contactos$"),  # Volver al menú de contactos
            CallbackQueryHandler(manejar_contactos_post_ver, pattern=rf"^{CALLBACK_VOLVER}$"),
            CallbackQueryHandler(manejar_contactos_post_ver, pattern=rf"^{CALLBACK_MENU_PRINCIPAL}$"),
            CallbackQueryHandler(manejar_contactos_post_ver, pattern="^finalizar$"),
        ],

            ESTADO_CONTACTOS_ACCIONES: [
                CallbackQueryHandler(manejar_contactos_acciones, pattern=rf"^modificar_\d+$"),
                CallbackQueryHandler(manejar_contactos_acciones, pattern=rf"^borrar_\d+$"),
                
                CallbackQueryHandler(manejar_contactos_acciones, pattern="^seguir_modificando$"),
                CallbackQueryHandler(manejar_contactos_acciones, pattern="^finalizar_modificacion$"),

                CallbackQueryHandler(manejar_contactos_acciones, pattern=rf"^{CALLBACK_VER_CONTACTOS}$"),
                # Handlers de navegación - TODOS registrados
                CallbackQueryHandler(manejar_contactos_acciones, pattern="^callback_anterior$"),
                CallbackQueryHandler(manejar_contactos_acciones, pattern="^callback_inicio$"),
                CallbackQueryHandler(manejar_contactos_acciones, pattern="^callback_finalizar$"),
                ],

            ESTADO_CONTACTO_MODIFICAR: [
            CallbackQueryHandler(modificar_contacto_handler, pattern="^campo_.*$"),   # 👈 captura selección de campo
            MessageHandler(filters.TEXT & ~filters.COMMAND, modificar_contacto_handler),  # 👈 captura el nuevo valor
            # Handler específico para botón Anterior en modificar contacto
            CallbackQueryHandler(lambda u, c: navegar_anterior_mensajeria(u, c, ESTADO_CONTACTO_MODIFICAR), pattern="^callback_anterior$"),
            CallbackQueryHandler(regresar_al_inicio, pattern="^callback_inicio$"),
        ],
            
            # Flujo de borrado de contacto (confirmación Sí/No)
            ESTADO_CONTACTO_BORRAR: [
                CallbackQueryHandler(confirmar_borrado_contacto, pattern=rf"^confirmar_borrado_.*$"),
                CallbackQueryHandler(confirmar_borrado_contacto, pattern=rf"^volver_info_\d+$"),
                CallbackQueryHandler(confirmar_borrado_contacto, pattern="^callback_inicio$"),
                ],

            # Agregar contacto

            ESTADO_CONTACTOS_AGREGAR: [
                MessageHandler(filters.TEXT & ~filters.COMMAND, agregar_contacto_handler),
                # Handler específico para botón Anterior en agregar contacto
                CallbackQueryHandler(lambda u, c: navegar_anterior_mensajeria(u, c, ESTADO_CONTACTOS_AGREGAR), pattern="^callback_anterior$"),
                CallbackQueryHandler(regresar_al_inicio, pattern="^callback_inicio$"),
                ],

        },
        fallbacks=[CommandHandler("cancelar", cancelar)],
    )

  # 🔑 Añadimos el ConversationHandler principal
    # NOTA: Los handlers de "Anterior" e "Inicio" ahora están dentro de cada estado del ConversationHandler
    # para que funcionen correctamente y actualicen el estado
    application.add_handler(conv_handler)
    
    # Handler global para "Inicio" como fallback (solo si no está en ESTADO_MENU_PRINCIPAL)
    # Este handler se ejecutará si el ConversationHandler no está en un estado que capture el callback
    application.add_handler(CallbackQueryHandler(regresar_al_inicio, pattern="^callback_inicio$"))
    
    # Handler global para "Finalizar" como fallback (cierra la conversación)
    # Este handler se ejecutará si el ConversationHandler no está en un estado que capture el callback
    application.add_handler(CallbackQueryHandler(finalizar_conversacion, pattern="^callback_finalizar$"))
    
    # 🔑 Handlers globales para el menú principal (cuando el ConversationHandler está inactivo)
    application.add_handler(CallbackQueryHandler(manejar_menu_principal_global, pattern=rf"^{CALLBACK_OPCION_REPORTE}|{CALLBACK_OPCION_MENSAJERIA}$"))

    # 🔑 Handler global para WebApp
    application.add_handler(MessageHandler(filters.StatusUpdate.WEB_APP_DATA, handle_webapp))

    # Iniciar el bot
    application.run_polling(allowed_updates=Update.ALL_TYPES)




if __name__ == "__main__":
    main()  