# Manual de Usuario - Bot de Alertas Tempranas FONPESCA

## 📋 Tabla de Contenido
1. [Introducción](#introducción)
2. [Acceso y Autenticación](#acceso-y-autenticación)
3. [Menú Principal](#menú-principal)
4. [Módulo de Reportes](#módulo-de-reportes)
5. [Módulo de Mensajería](#módulo-de-mensajería)
6. [Niveles de Alerta](#niveles-de-alerta)
7. [Tipos de Reporte](#tipos-de-reporte)
8. [Gestión de Contactos](#gestión-de-contactos)
9. [Navegación y Comandos](#navegación-y-comandos)
10. [Preguntas Frecuentes](#preguntas-frecuentes)

---

## 🚀 Introducción

El Bot de Alertas Tempranas FONPESCA es un sistema automatizado diseñado para el registro, gestión y comunicación de alertas tempranas dentro de la organización. El bot opera a través de Telegram y permite a los usuarios autorizados:

- Registrar reportes de alertas tempranas
- Enviar mensajes masivos a contactos
- Gestionar directorio de contactos
- Clasificar alertas por nivel de criticidad

---

## 🔐 Acceso y Autenticación

### Requisitos de Acceso
- Tener instalado Telegram
- Estar registrado en la base de datos del sistema
- Contar con credenciales válidas (cédula)

### Proceso de Autenticación
1. **Inicio**: Envía cualquier mensaje al bot o usa el comando `/start`
2. **Identificación**: Ingresa tu número de cédula (solo números)
3. **Verificación**: El sistema valida tus credenciales en la base de datos
4. **Acceso**: Según tu rol, obtendrás acceso a diferentes funcionalidades

### Roles y Permisos
- **Director**: Acceso completo a Reportes y Mensajería
- **Gerente Estatal**: Acceso a Reportes
- **Responsable**: Acceso a Reportes

---

## 🏠 Menú Principal

Una vez autenticado, el menú principal muestra las opciones disponibles según tu rol:

### Para Directores:
- 📊 **Reportes**: Crear y gestionar reportes de alertas
- 📱 **Mensajería**: Enviar mensajes masivos y gestionar contactos

### Para Gerentes y Responsables:
- 📊 **Reportes**: Crear y gestionar reportes de alertas

---

## 📝 Módulo de Reportes

### Flujo de Creación de Reporte

#### 1. Selección de Nivel de Alerta
El sistema clasifica las alertas en cuatro niveles:

- 🟢 **VERDE**: Situación normal, bajo riesgo
- 🟡 **AMARILLA**: Precaución, riesgo moderado  
- 🟠 **NARANJA**: Alerta, riesgo alto
- 🔴 **ROJA**: Emergencia, riesgo crítico

#### 2. Tipo de Reporte
- **Operacional**: Eventos relacionados con operaciones y logística
- **Comunicacional**: Eventos relacionados con medios y comunicación

#### 3. Información Requerida

**Para Reportes Operacionales:**
- Tipo de evento
- Descripción técnica
- Actores clave involucrados
- Recursos comprometidos
- Acciones ejecutadas
- Verificación de amenazas y violencia
- Observaciones adicionales

**Para Reportes Comunicacionales:**
- Tipo de evento comunicacional
- Descripción técnica
- Tipo de medio (Red Social, Prensa, Radio, TV)
- Medio específico
- Contenido difundido
- Audiencia afectada
- Actores clave
- Fecha de publicación
- Verificación de amenazas y violencia
- Observaciones adicionales

#### 4. Adjuntar Multimedia
- Puedes adjuntar hasta 5 archivos (imágenes, videos, documentos)
- Formatos soportados: JPG, PNG, MP4, PDF, DOC, DOCX

#### 5. Resumen y Confirmación
- El sistema muestra un resumen completo del reporte
- Puedes modificar cualquier campo antes de enviar
- Confirmación final para enviar el reporte

---

## 📱 Módulo de Mensajería (Solo Directores)

### Funcionalidades Principales

#### 1. Enviar Mensajes Masivos
- Selecciona contactos de tu directorio
- Escribe y envía mensajes personalizados
- Historial de mensajes enviados

#### 2. Gestión de Contactos
- **Ver contactos**: Consulta el directorio completo
- **Agregar contactos**: Registra nuevos contactos
- **Modificar contactos**: Actualiza información existente
- **Eliminar contactos**: Remueve contactos del sistema

#### 3. Información de Contacto
Cada contacto contiene:
- Nombre completo
- Cédula
- Teléfono
- Estado
- Cargo
- Chat ID (para mensajes por Telegram)

---

## 🎯 Niveles de Alerta Detallados

### 🟢 Nivel Verde
- **Descripción**: Situación normal, sin riesgos significativos
- **Respuesta**: Monitoreo continuo
- **Tiempo de respuesta**: 24-48 horas

### 🟡 Nivel Amarillo  
- **Descripción**: Situación de precaución, riesgo moderado
- **Respuesta**: Atención especial, seguimiento cercano
- **Tiempo de respuesta**: 12-24 horas

### 🟠 Nivel Naranja
- **Descripción**: Situación de alerta, riesgo alto
- **Respuesta**: Acciones inmediatas requeridas
- **Tiempo de respuesta**: 6-12 horas

### 🔴 Nivel Rojo
- **Descripción**: Situación de emergencia, riesgo crítico
- **Respuesta**: Acción inmediata y coordinada
- **Tiempo de respuesta**: Inmediata (< 6 horas)

---

## 📋 Tipos de Reporte

### Reportes Operacionales
Eventos relacionados con:
- Operaciones de pesca
- Logística y transporte
- Infraestructura
- Recursos humanos
- Seguridad operacional

### Reportes Comunicacionales
Eventos relacionados con:
- Publicaciones en redes sociales
- Cobertura de prensa
- Transmisiones de radio/TV
- Comunicados oficiales
- Rumores o desinformación

---

## 👥 Gestión de Contactos

### Agregar Nuevo Contacto
1. Selecciona "Contactos" desde el menú de mensajería
2. Elige "Agregar Contacto"
3. Ingresa la información requerida:
   - Nombre
   - Apellido
   - Cédula
   - Teléfono
   - Estado
   - Cargo

### Modificar Contacto
1. Selecciona el contacto a modificar
2. Elige el campo a actualizar
3. Ingresa el nuevo valor
4. Confirma los cambios

### Eliminar Contacto
1. Selecciona el contacto a eliminar
2. Confirma la eliminación
3. El contacto será removido permanentemente

---

## 🧭 Navegación y Comandos

### Botones de Navegación Universal
- **🏠 Inicio**: Vuelve al menú principal desde cualquier pantalla
- **⬅️ Anterior**: Regresa al paso anterior del flujo
- **❌ Cancelar**: Cancela la operación actual
- **✅ Enviar**: Confirma y envía el reporte/mensaje

### Comandos Disponibles
- `/start`: Inicia el bot o reinicia la sesión
- `/cancelar`: Cancela la operación actual

### Atajos de Teclado
- **Tab**: Navegar entre opciones
- **Enter**: Confirmar selección
- **Escape**: Cancelar operación

---

## ❓ Preguntas Frecuentes

### ¿Qué hago si olvido mi cédula?
Contacta al administrador del sistema para verificar tus credenciales.

### ¿Puedo modificar un reporte ya enviado?
No, los reportes enviados no pueden modificarse. Sin embargo, puedes generar un nuevo reporte con la información corregida.

### ¿Cuántos archivos puedo adjuntar?
Puedes adjuntar hasta 5 archivos por reporte, con un tamaño máximo de 20MB por archivo.

### ¿Quién puede ver los reportes que envío?
Los reportes son enviados automáticamente a los canales autorizados según el tipo:
- Reportes operacionales: Director de Operaciones
- Reportes comunicacionales: Coordinadora de Comunicaciones

### ¿Qué pasa si pierdo la conexión mientras envío un reporte?
El sistema guarda tu progreso. Cuando vuelvas a conectarte, puedes continuar desde donde quedaste.

### ¿Cómo sé si mi reporte fue recibido?
Recibirás una confirmación automática con el código único de tu reporte.

### ¿Puedo enviar mensajes a contactos no registrados?
No, solo puedes enviar mensajes a contactos previamente registrados en el sistema.

---

## 📞 Soporte Técnico

Para asistencia técnica o reportar problemas:
- **Correo**: soporte@fonpesca.gob.ve
- **Teléfono**: +58 212-XXX-XXXX
- **Horario**: Lunes a Viernes, 8:00 AM - 5:00 PM

---

## 📝 Notas Importantes

- Este sistema es exclusivo para personal autorizado de FONPESCA
- Toda la información registrada es confidencial
- El uso indebido del sistema puede resultar en la suspensión del acceso
- Mantén tus credenciales seguras y no las compartas

---

**Versión del Manual**: 1.0  
**Fecha de Actualización**: Febrero 2026  
**Sistema**: Bot de Alertas Tempranas FONPESCA v2.0

---

*© 2026 FONPESCA - Todos los derechos reservados*
