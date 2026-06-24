# Semana 13: Seguridad en Bases de Datos

## Objetivo
Implementar seguridad integral en BD: respaldos, clasificación, cifrado, enmascaramiento, anonimización y monitoreo.

## Pilares de Seguridad

**Confidencialidad**: Solo usuarios autorizados accedan  
**Integridad**: Datos correctos y consistentes  
**Disponibilidad**: Información accesible cuando se necesita

## 1. Respaldo y Recuperación

**Tipos**
- **Completo**: Copia total de la BD. Punto de referencia esencial.
- **Incremental**: Solo cambios desde último respaldo. Ahorra espacio y tiempo.
- **Diferencial**: Cambios desde último respaldo completo. Más rápido que incremental.
- **Logs de transacciones**: Copia de registros. Recuperación punto a punto.
- **Otros**: Snapshots, replicación, backups en nube.

**Objetivo**: Proteger contra fallos, errores, ataques, desastres.

## 2. Clasificación de Datos

Aplicar nivel adecuado de protección según sensibilidad.

**PÚBLICOS**: Acceso sin restricción  
**SEMI PRIVADOS**: Información interna, acceso limitado  
**PRIVADOS**: Datos personales, acceso restringido  
**SENSIBLES**: Información crítica/legal, máxima protección

## 3. Enmascaramiento de Datos

Ocultar datos reales, reemplazar por valores ficticios pero realistas. Mantiene estructura/formato.

**Ejemplos**
```
Real: Juan Pérez → Enmascarado: J*** P****
Real: juan.perez@empresa.com → j********@dominio.com
Real: 123-45-6789 → 987-65-4321
Real: 5577 8899 0011 2233 → 5555 8888 1111 2222
```

**Usos**: Testing, capacitación, compartir datos sin exponer información sensible, cumplimiento normativo.

## 4. Fases para Correcta Administración

**1. Control de Acceso**
- Gestión de usuarios y roles
- Principio de mínimo privilegio
- Autenticación fuerte
- Revisión periódica de permisos

**2. Datos Sensibles y Críticos**
- Identificar y clasificar
- Definir criticidad
- Aplicar controles específicos

**3. Cifrado de Datos**
- Cifrado en tránsito (TLS/SSL)
- Cifrado en reposo (TDE, discos, backups)
- Gestión segura de llaves

**4. Anonimización**
- Eliminar o anonimizar datos personales
- Usar técnicas: enmascaramiento, tokenización, aleatorización
- Cumplimiento normativo (GDPR, PCI-DSS)

**5. Monitoreo**
- Auditoría y registros
- Detección de actividades sospechosas
- Alertas y respuesta a incidentes

## 5. Buenas Prácticas

✓ **Políticas y procedimientos**: Definir y mantener actualizadas  
✓ **Principio de mínimo privilegio**: Solo permisos necesarios  
✓ **Actualizaciones y parches**: Mantener sistema gestor actualizado  
✓ **Respaldos seguros**: Periódicos y probados  
✓ **Monitoreo continuo**: Supervisar accesos, cambios, rendimiento  
✓ **Capacitación**: Entrenar personal en seguridad  
✓ **Cumplimiento normativo**: ISO 27001, GDPR, PCI-DSS, etc.

## Objetivo Final

Proteger confidencialidad, integridad y disponibilidad de información para garantizar continuidad operativa y confianza de usuarios.

## Entregables

- Plan de seguridad documentado
- Estrategia de respaldos implementada
- Clasificación de datos realizada
- Cifrado en tránsito y reposo
- Enmascaramiento de datos sensibles
- Políticas de control de acceso
- Monitoreo y auditoría activos
- Documentación completa

## Puntos Clave

✓ Seguridad integral: múltiples capas  
✓ Respaldos = tu red de seguridad  
✓ Clasificación = protección eficiente  
✓ Cifrado = dato inaccesible sin clave  
✓ Monitoreo = detección temprana  
✓ Cumplimiento = obligatorio, no opcional  
✓ Capacitación = eslabón más débil es el humano
