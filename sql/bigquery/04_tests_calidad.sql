-- 1. Claves primarias duplicadas (o nulas).
SELECT 'categorias' AS tabla, id_categoria AS id, COUNT(*) AS filas
FROM shoppy.categorias GROUP BY id_categoria
HAVING COUNT(*) > 1 OR id_categoria IS NULL
UNION ALL
SELECT 'proveedores', id_proveedor, COUNT(*)
FROM shoppy.proveedores GROUP BY id_proveedor
HAVING COUNT(*) > 1 OR id_proveedor IS NULL
UNION ALL
SELECT 'piezas', id_pieza, COUNT(*)
FROM shoppy.piezas GROUP BY id_pieza
HAVING COUNT(*) > 1 OR id_pieza IS NULL
UNION ALL
SELECT 'suministros', id_suministro, COUNT(*)
FROM shoppy.suministros GROUP BY id_suministro
HAVING COUNT(*) > 1 OR id_suministro IS NULL;

-- 2. Claves foráneas huérfanas.
SELECT 'piezas' AS tabla, p.id_pieza AS id, 'categoria' AS referencia
FROM shoppy.piezas AS p
WHERE NOT EXISTS (
    SELECT 1 FROM shoppy.categorias AS c WHERE c.id_categoria = p.id_categoria
)
UNION ALL
SELECT 'suministros', s.id_suministro, 'proveedor'
FROM shoppy.suministros AS s
WHERE NOT EXISTS (
    SELECT 1 FROM shoppy.proveedores AS p WHERE p.id_proveedor = s.id_proveedor
)
UNION ALL
SELECT 'suministros', s.id_suministro, 'pieza'
FROM shoppy.suministros AS s
WHERE NOT EXISTS (
    SELECT 1 FROM shoppy.piezas AS p WHERE p.id_pieza = s.id_pieza
);

-- 3. Comparamos el número de filas con SQLite (parámetros desde Python).
WITH cuadre AS (
    SELECT 'categorias' AS tabla, COUNT(*) AS filas_bq, @n_categorias AS filas_sqlite
    FROM shoppy.categorias
    UNION ALL
    SELECT 'proveedores', COUNT(*), @n_proveedores FROM shoppy.proveedores
    UNION ALL
    SELECT 'piezas', COUNT(*), @n_piezas FROM shoppy.piezas
    UNION ALL
    SELECT 'suministros', COUNT(*), @n_suministros FROM shoppy.suministros
)
SELECT tabla, filas_bq, filas_sqlite
FROM cuadre
WHERE filas_bq != filas_sqlite;

-- 4. Valores imposibles que SQLite y BigQuery tratan de manera distinta.
SELECT 'piezas' AS tabla, id_pieza AS id, 'precio negativo o nulo' AS motivo
FROM shoppy.piezas
WHERE precio < 0 OR precio IS NULL
UNION ALL
SELECT 'suministros', id_suministro, 'cantidad no positiva o nula'
FROM shoppy.suministros
WHERE cantidad <= 0 OR cantidad IS NULL
UNION ALL
SELECT 'suministros', id_suministro, 'fecha futura o nula'
FROM shoppy.suministros
WHERE fecha > CURRENT_DATE('Europe/Madrid') OR fecha IS NULL;
