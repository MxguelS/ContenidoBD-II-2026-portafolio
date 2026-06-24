# Semana 12: Aplicaciones con MongoDB y Mongo Compass

## Objetivo
Crear aplicaciones con MongoDB usando Mongo Compass para gestión visual de datos NoSQL.

## MongoDB: Arquitectura

**Estructura**
- **Clientes/Aplicaciones**: Web, móviles, escritorio, Compass
- **Servidor MongoDB**: Procesos (mongod, mongos, config server)
- **Bases de Datos**: Múltiples BD (universidad_db, ventas_db, recursos_humanos_db)
- **Colecciones**: Tablas NoSQL (estudiantes, cursos, matriculas)
- **Documentos**: Registros JSON/BSON

## Mongo Compass

GUI oficial para MongoDB. Permite:
- Gestión visual de BD
- Crear/editar documentos
- Ejecutar queries
- Análisis de esquema
- Índices y performance

## Configuración del Servidor

**Archivo**: mongod.conf
- localhost:27017 (puerto por defecto)
- Autenticación: usuarios y roles
- Seguridad: SSL/TLS, Firewall
- Rendimiento: memoria, cache, índices

## Procesos Principales

**mongod**: Proceso principal del servidor

**mongos**: Router de sharding para distribución

**config server**: Metadatos del cluster

## Flujo de Datos

```
Cliente/App → Conexión (Driver) → mongod → Acceso BD → Respuesta Cliente
```

## Características Principales

✓ Esquema flexible (JSON/BSON)  
✓ Alta escalabilidad (Replica Sets, Sharding)  
✓ Alta disponibilidad (Failover automático)  
✓ Rendimiento óptimo (Índices, agregaciones)  
✓ Seguridad avanzada (Roles, SSL, Autenticación)  
✓ Despliegue flexible (Local, Nube, Atlas o Híbrido)

## Ventajas MongoDB

✓ Esquema flexible (datos no estructurados)  
✓ Ideal para datos flexibles  
✓ Desarrollo ágil y rápido  
✓ Integración fácil con muchas tecnologías  
✓ Comunidad activa y gran soporte

## Aplicaciones Típicas

- Sistemas de gestión académica (estudiantes, cursos, calificaciones)
- E-commerce (productos, órdenes, usuarios)
- Redes sociales (posts, comentarios, usuarios)
- IoT (sensores, datos en tiempo real)
- Análisis de datos (logs, métricas)

## Actividades

- Instalar MongoDB y Mongo Compass
- Crear BD de ejemplo
- Insertar documentos vía Compass
- Crear consultas visuales
- Analizar esquema
- Implementar índices
- Crear aplicaciones conectadas

## Entregables

- MongoDB instalado y funcionando
- Mongo Compass con datos operacionales
- Múltiples colecciones pobladas
- Queries complejas documentadas
- Aplicación Python/Node que use la BD
- Documentación de arquitectura

## Puntos Clave

✓ Compass simplifica gestión de MongoDB  
✓ Documentos flexibles = desarrollo rápido  
✓ Sharding = escalabilidad horizontal  
✓ Replica Sets = alta disponibilidad  
✓ Índices = mejor performance  
✓ NoSQL no significa sin estructura: planificar schema

## Estructura Semana 12

```
Semana-12/
├── README.md
├── Recursos/
│   ├── MongoDB-Arquitectura.png (infografía)
│   └── Configuracion-Compass.md
└── Practicas/
    ├── Practica-1-Instalacion.md
    ├── Practica-2-Compass-Basico.md
    ├── Practica-3-Queries.md
    └── Practica-4-Aplicacion.md
```
