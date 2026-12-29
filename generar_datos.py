import sqlite3
import random
import datetime as dt
from pathlib import Path
from faker import Faker

random.seed(42)
Faker.seed(42)
fake = Faker("es_ES")


base_dir = Path(__file__).resolve().parent
ruta_esquema = base_dir / "sql" / "01_esquema.sql"
ruta_db = base_dir / "data" / "shoppy.db"

ruta_db.parent.mkdir(parents=True, exist_ok=True)

conn = sqlite3.connect(ruta_db)
conn.execute("PRAGMA foreign_keys = ON;")
conn.executescript(ruta_esquema.read_text(encoding="utf-8"))

cur = conn.cursor()

# Categorías (6)
categorias_data = [
    ("Sensores", (2.0, 60.0)),
    ("Cables", (1.0, 25.0)),
    ("Placas", (5.0, 150.0)),
    ("Fuentes", (10.0, 180.0)),
    ("Periféricos", (8.0, 120.0)),
    ("Conectores", (0.5, 20.0)),
]
cur.executemany(
    "INSERT INTO categorias (nombre) VALUES (?);",
    [(nombre,) for nombre, _ in categorias_data],
)

cat_rows = cur.execute("SELECT id_categoria, nombre FROM categorias;").fetchall()
rangos_precio = dict(categorias_data)
categorias_ids = [(cid, rangos_precio[nombre]) for cid, nombre in cat_rows]

# Proveedores (30) — ciudad y provincia coherentes
ubicaciones = [
    ("Madrid", "Madrid"),
    ("Barcelona", "Barcelona"),
    ("Valencia", "Valencia"),
    ("Sevilla", "Sevilla"),
    ("Bilbao", "Bizkaia"),
    ("Zaragoza", "Zaragoza"),
    ("Málaga", "Málaga"),
    ("Alicante", "Alicante"),
]
proveedores = [
    (fake.company(), fake.street_address(), ciudad, provincia)
    for ciudad, provincia in (random.choice(ubicaciones) for _ in range(30))
]
cur.executemany(
    """
    INSERT INTO proveedores (nombre, direccion, ciudad, provincia)
    VALUES (?, ?, ?, ?);
    """,
    proveedores,
)

# 6. Piezas (100)
colores = ["Negro", "Blanco", "Azul", "Verde", "Gris", None]
prefijos_por_cat = {
    "Sensores": "Sensor",
    "Cables": "Cable",
    "Placas": "Placa",
    "Fuentes": "Fuente",
    "Periféricos": "Periférico",
    "Conectores": "Conector",
}
id_a_nombre = {cid: nombre for cid, nombre in cat_rows}

piezas = []
for _ in range(100):
    id_cat, (p_min, p_max) = random.choice(categorias_ids)
    prefijo = prefijos_por_cat.get(id_a_nombre[id_cat], "Pieza")
    nombre = f"{prefijo} {fake.bothify('??-###')}"
    color = random.choice(colores)
    precio = round(random.uniform(p_min, p_max), 2)
    piezas.append((nombre, color, precio, id_cat))

cur.executemany(
    """
    INSERT INTO piezas (nombre, color, precio, id_categoria)
    VALUES (?, ?, ?, ?);
    """,
    piezas,
)

# Suministros (3.000 en los últimos 2 años, sin fechas futuras)
prov_ids = [r[0] for r in cur.execute("SELECT id_proveedor FROM proveedores;").fetchall()]
pieza_ids = [r[0] for r in cur.execute("SELECT id_pieza FROM piezas;").fetchall()]

hoy = dt.date.today()
inicio = hoy - dt.timedelta(days=730)
rango_dias = (hoy - inicio).days

suministros = [
    (
        random.choice(prov_ids),
        random.choice(pieza_ids),
        (inicio + dt.timedelta(days=random.randint(0, rango_dias))).isoformat(),
        random.randint(1, 200),
    )
    for _ in range(3000)
]
cur.executemany(
    """
    INSERT INTO suministros (id_proveedor, id_pieza, fecha, cantidad)
    VALUES (?, ?, ?, ?);
    """,
    suministros,
)

# Guardar y cerrar
conn.commit()

for tabla in ("categorias", "proveedores", "piezas", "suministros"):
    total = cur.execute(f"SELECT COUNT(*) FROM {tabla};").fetchone()[0]
    print(f"{tabla}: {total}")

conn.close()