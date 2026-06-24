# Seguridad en MySQL (Nivel Avanzado)

Confidencialidad, integridad, disponibilidad · Control de accesos y auditoría · Protección contra ataques comunes.

## 1. Arquitectura de seguridad

- Cliente → Servidor MySQL
- Firewall + WAF
- Control de usuarios y roles
- Logs y monitoreo

## 2. Gestión de usuarios

```sql
CREATE USER 'user'@'host' IDENTIFIED BY 'password';
-- ALTER USER ... / DROP USER ...
```

Autenticación por host.

## 3. Roles y privilegios

```sql
GRANT SELECT, INSERT ON db.* TO 'user';
-- REVOKE <privilegios> ON db.* FROM 'user';
```

Principio de menor privilegio.

## 4. SQL Injection (ataque)

- Entrada maliciosa en formularios.
- Ejemplo de payload: `' OR '1'='1`
- Riesgo: acceso no autorizado.

## 5. Prevención de SQL Injection

- Consultas preparadas.
- Validación de entradas.
- Principio de menor privilegio.

## 6. Auditoría en MySQL

- Logs de consultas.
- Registro de conexiones.
- Plugins de auditoría.

## 7. Respaldos (backups)

Tipos: completo, incremental, diferencial. Herramienta: `mysqldump`. Recomendación: automatización.

### Ejemplo de backup

```bash
mysqldump -u root -p db > backup.sql
```

### Restauración

```bash
mysql -u root -p db < backup.sql
```

## 8. Buenas prácticas

- Contraseñas fuertes.
- Backups periódicos.
- Auditoría constante.
- Actualizaciones.

## 9. Conclusión

La seguridad es un proceso continuo orientado a proteger datos críticos.