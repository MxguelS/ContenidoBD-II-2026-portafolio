# Guía para ejecutar el proyecto KPI Dashboard en Windows

*(Funciona en Windows 10 / Windows 11)*

## 1. Instalar Python (si no lo tienen)

- Ir a [python.org/downloads](https://www.python.org/downloads).
- Descargar Python 3.11 o 3.12 para Windows.
- Abrir el instalador.
- **IMPORTANTE** — marcar la casilla **✔ Add Python to PATH**.
- Click en **Install Now**.

## 2. Descargar el proyecto

Colocarlo en una carpeta sencilla, por ejemplo:

```
C:\kpi_dashboard\
```

## 3. Abrir PowerShell o CMD

Presionar `Win + R` → escribir `powershell` → Enter. Luego navegar a la carpeta:

```powershell
cd C:\kpi_dashboard
```

## 4. Crear el entorno virtual (venv)

```powershell
python -m venv venv
```

Esto crea una carpeta `venv` con Python aislado.

## 5. Activar el entorno virtual

```powershell
.\venv\Scripts\activate
```

Cuando funcione verán esto:

```
(venv) PS C:\kpi_dashboard>
```

## 6. Instalar Flask y dependencias

```powershell
pip install flask reportlab
```

Si usas MongoDB:

```powershell
pip install pymongo
```

## 7. Ejecutar la aplicación

```powershell
flask run
```

O si usas `app.py` directamente:

```powershell
python app.py
```

Se abrirá:

```
Running on http://127.0.0.1:5000
```

Entrar en el navegador a 👉 **http://127.0.0.1:5000** y listo.