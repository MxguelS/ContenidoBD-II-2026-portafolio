# Seguridad en Bases de Datos

Respaldo, recuperación, clasificación, enmascaramiento y buenas prácticas.
![alt text](image.png)
## Objetivos

Comprender los mecanismos de protección y la administración segura de bases de datos.

## Importancia de la seguridad

Protección de la información, cumplimiento normativo y continuidad operativa.

## Respaldo y recuperación

Conceptos fundamentales y objetivos. Tipos de respaldo:

| Tipo | Qué copia |
|---|---|
| Completo | Copia total de la base de datos. |
| Incremental | Solo los cambios desde el último respaldo. |
| Diferencial | Los cambios desde el último respaldo completo. |

- **Registro de transacciones:** permite recuperación a un punto en el tiempo.
- **Estrategias de recuperación:** RTO, RPO y planes de contingencia.
- **Importancia:** disponibilidad y continuidad del negocio.

## Clasificación de datos

| Categoría | Descripción |
|---|---|
| Públicos | Información disponible sin restricciones. |
| Semiprivados | Información con acceso limitado. |
| Privados | Información de acceso restringido. |
| Sensibles | Información crítica y protegida. |

## Enmascaramiento de datos

Protege la información en entornos no productivos. Técnicas: sustitución, aleatorización y tokenización.

## Administración de seguridad

Fases para una gestión efectiva:

- **Control de acceso:** usuarios, roles y privilegios.
- **Protección de datos sensibles:** identificación y clasificación.
- **Cifrado de datos:** en reposo y en tránsito.
- **Anonimización:** uso seguro de datos en pruebas y desarrollo.
- **Monitorización:** auditoría y seguimiento de actividades.

## Buenas prácticas

Actualizaciones, principio de mínimos privilegios y auditorías periódicas.

## Herramientas recomendadas

MySQL Enterprise, SQL Server, Oracle Audit, Imperva, Percona Toolkit.

## Caso de estudio

Implementación de seguridad en una universidad.

## Actividad práctica

Diseñar una política de respaldo y clasificación de datos.

## Conclusiones

La seguridad integral es un proceso continuo.