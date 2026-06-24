# ProgramaMongo — Sistema Universitario (Flask + MongoDB)

Aplicación web CRUD que gestiona **estudiantes**, **cursos** y **matrículas** de una universidad, usando Flask como backend y MongoDB Atlas como base de datos NoSQL. Incluye un dashboard con estadísticas y consultas de ejemplo.

## Stack

| Componente | Detalle |
|---|---|
| Backend | Flask 3.0.0 |
| Base de datos | MongoDB Atlas (`pymongo` 4.6.0), BD `Universidad_db` |
| Plantillas | Jinja2 (HTML server-side) |
| Config | `python-dotenv` (variables de entorno) |
| Frontend | HTML + CSS (`static/style.css`), JS embebido en plantillas |

## Estructura del proyecto

```
ProgramaMongo/
├── app_simple.py          # Aplicación principal (rutas + lógica)
├── requirements.txt       # Dependencias
├── static/
│   └── style.css          # Estilos
└── templates/
    ├── base.html          # Layout base (navbar "🎓 UniSystem")
    ├── index.html         # Dashboard con estadísticas
    ├── estudiantes.html   # Lista + alta de estudiantes
    ├── cursos.html        # Lista + alta de cursos
    ├── matriculas.html    # Lista paginada + alta de matrículas
    └── error.html         # Página de errores 404 / 500
```

*(La carpeta `venv/` es el entorno virtual; no es parte del código fuente.)*

## Base de datos — Colecciones

| Colección | Campos | Notas |
|---|---|---|
| `estudiantes` | `nombre`, `carrera`, `edad`, `email`, `estado` | edad 16–70; estado por defecto `activo` |
| `cursos` | `codigo`, `nombre`, `creditos` | código en mayúsculas; créditos 1–6 |
| `matriculas` | `estudiante_id`, `curso_id`, `nombre_estudiante`, `codigo_curso`, `fecha_matricula`, `estado` | relaciona estudiante ↔ curso vía `ObjectId` |

## Configuración / conexión

- `MONGODB_URI` y `SECRET_KEY` se leen de variables de entorno (con valores por defecto en el código).
- `get_db()` reutiliza una única conexión global (`_mongo_client`), hace `ping` y devuelve `(db, error)`.
- `@app.teardown_appcontext` cierra la conexión al finalizar.
- ⚠️ El código trae una `MONGODB_URI` por defecto con usuario y contraseña embebidos. Conviene moverla a un archivo `.env` y no subirla al repositorio.

## Funciones auxiliares

- `validar_email(email)` — valida formato con regex.
- `convertir_objectid(documentos)` — convierte `_id`, `estudiante_id`, `curso_id` de `ObjectId` a `str` para serializar a JSON.

## Rutas (páginas HTML)

| Ruta | Método | Función |
|---|---|---|
| `/` | GET | Dashboard con conteo de estudiantes, cursos y matrículas. |
| `/estudiantes` | GET | Lista los primeros 20 estudiantes. |
| `/cursos` | GET | Lista los primeros 20 cursos. |
| `/matriculas` | GET | Lista matrículas con paginación (`?page=N`, 20 por página). |

## API (JSON)

| Ruta | Método | Acción |
|---|---|---|
| `/api/estudiantes/crear` | POST | Crea estudiante (valida campos y edad 16–70). |
| `/api/cursos/crear` | POST | Crea curso (valida créditos 1–6, código en mayúsculas). |
| `/api/matriculas/crear` | POST | Matricula buscando estudiante por nombre y curso por código; evita duplicados (409). |
| `/api/estudiantes/lista` | GET | Lista `{nombre, _id}` ordenada (para dropdowns). |
| `/api/cursos/lista` | GET | Lista `{codigo, nombre, _id}` ordenada (para dropdowns). |
| `/api/consultas/estudiantes-mayores-20` | GET | Estudiantes con `edad > 20`. |
| `/api/consultas/cursos-3-creditos` | GET | Cursos con `creditos == 3`. |
| `/api/consultas/estadisticas` | GET | Conteo de documentos por colección. |

### Validaciones clave

- **Estudiante:** todos los campos requeridos; edad entera entre 16 y 70.
- **Curso:** todos los campos requeridos; créditos enteros entre 1 y 6.
- **Matrícula:** estudiante y curso deben existir (404 si no); bloquea matrícula duplicada (409).

### Consultas MongoDB de ejemplo (las "queries" del proyecto)

```python
db.estudiantes.find({'edad': {'$gt': 20}})   # mayores de 20
db.cursos.find({'creditos': 3})               # cursos de 3 créditos
db.estudiantes.count_documents({})            # estadísticas (conteo)
```

## Manejo de errores

`@app.errorhandler(404)` y `@app.errorhandler(500)` renderizan `error.html` con código y mensaje.

## Ejecución

```bash
pip install -r requirements.txt
python app_simple.py
# Abre en http://localhost:5000  (modo debug)
```