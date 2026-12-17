PRAGMA foreign_keys = ON;
DROP TABLE IF EXISTS suministros;
DROP TABLE IF EXISTS piezas;
DROP TABLE IF EXISTS categorias;
DROP TABLE IF EXISTS proveedores;

CREATE TABLE categorias (
    id_categoria INTEGER PRIMARY KEY AUTOINCREMENT,
    nombre TEXT NOT NULL UNIQUE
);
CREATE TABLE proveedores (
    id_proveedor INTEGER PRIMARY KEY AUTOINCREMENT,
    nombre TEXT NOT NULL,
    direccion TEXT,
    ciudad TEXT,
    provincia TEXT
);

CREATE TABLE piezas (
    id_pieza INTEGER PRIMARY KEY AUTOINCREMENT,
    nombre TEXT NOT NULL,
    color TEXT,
    precio REAL NOT NULL CHECK (precio >= 0),
    id_categoria INTEGER NOT NULL REFERENCES categorias(id_categoria)
);

CREATE TABLE suministros (
    id_suministro INTEGER PRIMARY KEY AUTOINCREMENT,
    id_proveedor INTEGER NOT NULL REFERENCES proveedores(id_proveedor),
    id_pieza INTEGER NOT NULL REFERENCES piezas(id_pieza),
    fecha TEXT NOT NULL,
    cantidad INTEGER NOT NULL CHECK (cantidad > 0)
);