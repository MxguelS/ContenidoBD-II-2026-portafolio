# Proyecto #1 — Integración de MySQL con Python (Presentación)

**Universidad Tecnológica de Panamá** · Facultad de Ingeniería de Sistemas Computacionales · Departamento de Programación de Computadoras · Licenciatura en Desarrollo y Gestión de Software
**Integrantes:** Miguel Sánchez, Marlon Dixon · **Facilitador:** Prof. Antonio · Panamá 2026

## Introducción

Sistema automatizado que conecta una aplicación en Python con la base de datos relacional `Comercio_Electronico` en MySQL. Demuestra la arquitectura cliente-servidor en el mundo real, con procesos comerciales automáticos, eficientes y protegidos mediante control estricto de seguridad y permisos. Integra el aplicativo de IA **C.B.D.R — Q.C**, que permite consultar la base de datos en lenguaje natural, generando SQL automáticamente.

Stack: **MySQL · Python · Streamlit · LM Studio**.

## Objetivos del proyecto

Desarrollar e integrar una solución que automatice la gestión de un comercio electrónico, garantizando persistencia, seguridad avanzada y trazabilidad mediante la conexión directa entre MySQL y Python.

- **Persistencia:** datos almacenados de forma confiable en MySQL.
- **Seguridad avanzada:** control de roles, permisos y validación de consultas SQL en múltiples capas.
- **Automatización:** triggers, stored procedures y funciones para procesos automáticos.
- **IA integrada:** consultas en lenguaje natural convertidas a SQL por un modelo de IA local.

## Herramientas tecnológicas

| Herramienta | Rol |
|---|---|
| MySQL | Gestión robusta de bases de datos relacionales, seguridad integrada y soporte ACID. |
| Python | Conexión y automatización de procesos mediante scripts. |
| Conector | `mysql-connector-python` para comunicación cliente-servidor. |
| Streamlit | Framework web para la interfaz del aplicativo C.B.D.R. |
| LM Studio | Servidor de IA local que ejecuta Qwen2.5-Coder para generar SQL. |

## Estructura de la base de datos

| Tabla | Descripción |
|---|---|
| categorias | Clasificación de productos del catálogo. |
| clientes | Registro de usuarios y datos de contacto. |
| productos | Inventario con precios y stock disponible. |
| pedidos | Relación entre clientes y sus compras. |
| pagos | Control financiero y métodos de pago. |

Tablas en MySQL Workbench: `auditoria_eventos`, `categorias`, `clientes`, `pagos`, `pedidos`, `productos` (+ Views).

## Diagrama ER (relaciones)

- `productos.id_categoria → categorias.id_categoria`
- `pedidos.id_cliente → clientes.id_cliente`
- `pedidos.id_producto → productos.id_producto`
- `pagos.id_pedido → pedidos.id_pedido`
- `auditoria_eventos` (independiente): `id_evento`, `usuario`, `accion`, `tabla_afectada`, `descripcion`, `fecha_evento`.

## Programación SQL avanzada

- **Vistas:** `vista_ventas_completas` (reportes de ventas) y `vista_detalle_pagos` (detalles financieros). Simplifican consultas complejas para el front-end.
- **Triggers:** auditoría inmediata al insertar clientes; trazabilidad automática sin intervención manual.
- **Stored procedures:** lógica ejecutada en el servidor, evita exposición directa de tablas, mayor velocidad y seguridad con parámetros.
- **Functions:** registro automático de auditoría, filtrado de productos por categoría, reutilización de lógica de negocio.

## Trazabilidad y auditoría

Cada acción se registra para fines de ciberseguridad y control total:

- **Fecha y hora:** `DATETIME` con marca temporal exacta del evento.
- **Usuario responsable:** usuario MySQL que ejecutó la operación.
- **Acción realizada:** INSERT, UPDATE o DELETE capturada automáticamente.
- **Tabla afectada:** registro de qué tabla fue impactada.

## C.B.D.R — Q.C: ¿qué es?

Aplicación que permite consultar MySQL en lenguaje natural, sin escribir SQL. Flujo:

1. **Usuario habla:** escribe su pregunta en español desde Streamlit.
2. **IA genera SQL:** LM Studio + Qwen2.5-Coder convierte la pregunta a SQL válido.
3. **MySQL responde:** se ejecuta la consulta y los resultados aparecen como tabla.

## Arquitectura del proyecto

```
DashBoard_SQL/
├── app.py                  # Punto de entrada. Configura Streamlit e inicializa el estado.
├── modules/
│   ├── config.py
│   ├── database.py         # Conexión y ejecución de queries en MySQL.
│   ├── roles.py            # Detecta el rol del usuario desde MySQL GRANTS.
│   ├── session_state.py
│   ├── sql_validator.py    # Valida seguridad SQL y convierte errores a mensajes amigables.
│   ├── lm_estudio.py       # Integración con LM Studio — genera SQL desde lenguaje natural.
│   └── esquema_extraccion.py
└── ui/
    ├── barra_lateral.py
    └── main_panel.py
```

## Seguridad — Sistema de roles dinámico

1. **SHOW GRANTS:** Python ejecuta `SHOW GRANTS FOR CURRENT_USER()` al conectar.
2. **Parse privilegios:** extrae los verbos SQL del resultado (SELECT, INSERT…).
3. **Asigna rol:** mapea automáticamente al rol correspondiente.

| Rol | Permisos |
|---|---|
| Admin | SELECT · INSERT · UPDATE · DELETE · ALTER · CREATE · DROP |
| Supervisor | SELECT · INSERT · UPDATE |
| Analista | SELECT (con análisis avanzado) |
| Usuario Consulta | SELECT únicamente |

## Validaciones — 4 capas de seguridad

- **Capa 1 — Rol:** solo verbos permitidos por el rol MySQL.
- **Capa 2 — Keywords:** bloquea DROP, TRUNCATE, EXEC.
- **Capa 3 — Patrones:** detecta inyecciones SQL y ataques UNION.
- **Capa 4 — Errores amigables:** `get_friendly_error()` traduce errores técnicos.

```python
# Verificar operación permitida
first_token = tokens[0]
if first_token not in allowed_statements:
    allowed = ", ".join(sorted(allowed_statements))
    return False, (
        f"Su rol actual no posee permisos para realizar esta operación ({first_token}). "
        f"Solo se permiten: {allowed}."
    )

# Verificar keywords peligrosas
for keyword in SQL_DANGEROUS_KEYWORDS:
    if re.search(rf"\b{keyword}\b", sql_upper):
        return False, f"Operación peligrosa detectada y bloqueada: {keyword}."

# Verificar patrones peligrosos
for pattern in _DANGEROUS_PATTERNS:
    if re.search(pattern, sql_upper, re.IGNORECASE | re.DOTALL):
        return False, "La consulta contiene patrones no permitidos por seguridad."

logger.info("SQL validado como seguro.")
return True, sql_clean
```

## Funciones y evidencia de ejecución

Evidencia capturada en la app: rol detectado, esquema extraído, SQL generado y permisos validados. Métodos clave: `get_allowed_verbs_for_role()`, `get_schema_as_create_statements()`, `generate_sql_with_onesql()`, `check_operation_allowed()`.