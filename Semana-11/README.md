# Semana 11: MongoDB, Python y KPIs

## Objetivo
Trabajar con MongoDB (NoSQL) y Python para análisis de datos y KPIs.

## MongoDB vs SQL

MongoDB: BD NoSQL orientada a documentos, flexible, escalable.

| Aspecto | SQL | MongoDB |
|---------|-----|---------|
| Estructura | Tablas rígidas | Documentos flexibles |
| Escalabilidad | Vertical | Horizontal |
| Consultas | SQL | Query Language |

## Instalación

**PyMongo** (driver oficial)
```bash
pip install pymongo
pip install pandas matplotlib plotly
```

## Conceptos Clave

**Documentos**: Datos en JSON/BSON
```json
{
  "_id": ObjectId("60d5ec49f1b2c1a3e8c4d5e6"),
  "nombre": "Carlos",
  "email": "carlos@email.com",
  "edad": 28
}
```

**Colecciones**: Equivalentes a tablas
**Bases de Datos**: Contienen colecciones

## CRUD Básico

**Conexión**
```python
from pymongo import MongoClient
cliente = MongoClient('mongodb://localhost:27017/')
bd = cliente['mi_base_datos']
coleccion = bd['usuarios']
```

**INSERT**
```python
coleccion.insert_one({"nombre": "Juan", "edad": 30})
```

**FIND**
```python
usuario = coleccion.find_one({"nombre": "Juan"})
usuarios = coleccion.find({"edad": {"$gte": 25}})
```

**UPDATE**
```python
coleccion.update_one({"nombre": "Juan"}, {"$set": {"edad": 31}})
```

**DELETE**
```python
coleccion.delete_one({"nombre": "Juan"})
```

## Agregaciones y KPIs

```python
pipeline = [
    {"$match": {"activo": True}},
    {"$group": {"_id": "$ciudad", "total": {"$sum": 1}}},
    {"$sort": {"total": -1}}
]
resultados = coleccion.aggregate(pipeline)
```

## Análisis con Pandas

```python
import pandas as pd

documentos = list(coleccion.find())
df = pd.DataFrame(documentos)

print(df.describe())
print(df.groupby('ciudad')['edad'].mean())
```

## Visualización

```python
import matplotlib.pyplot as plt

usuarios_por_ciudad = df.groupby('ciudad').size()
usuarios_por_ciudad.plot(kind='bar', color='skyblue')
plt.show()
```

## Herramientas Complementarias
- Pandas: análisis
- NumPy: cálculos numéricos
- Matplotlib/Plotly: visualización
- FastAPI/Flask: APIs

## Entregables
- Conexión MongoDB desde Python
- CRUD completo
- Agregaciones y análisis
- Visualización de KPIs
- (Opcional) API REST

