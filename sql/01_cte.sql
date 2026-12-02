-- SQL I: CTE (WITH)
-- Correr con:  python sql/correr.py sql/01_cte.sql

-- ============================================================
-- EJEMPLO RESUELTO: ventas en pesos por farmacia, en noviembre
-- ============================================================
-- Paso 1 (la CTE): calcular el importe de cada venta de noviembre.
-- Paso 2 (la consulta final): sumar esos importes por farmacia.

WITH ventas_noviembre AS (
    SELECT
        v.farmacia_id,
        v.cantidad * p.precio AS importe
    FROM ventas v
    JOIN productos p ON p.id = v.producto_id
    WHERE strftime('%Y-%m', v.fecha) = '2026-11'
)
SELECT
    f.nombre,
    SUM(vn.importe) AS total_noviembre
FROM ventas_noviembre vn
JOIN farmacias f ON f.id = vn.farmacia_id
GROUP BY f.nombre
ORDER BY total_noviembre DESC;


-- ============================================================
-- TU EJERCICIO: ¿qué farmacias vendieron MÁS que el promedio en noviembre?
-- ============================================================
-- Pista: usa DOS CTE separadas por coma.
--   1) totales      → total de noviembre por farmacia (como el ejemplo)
--   2) promedio     → el promedio de esos totales
--   Consulta final  → las farmacias de "totales" cuyo total > el promedio
--
-- Esqueleto:
WITH totales AS (
    SELECT
        v.farmacia_id,
        SUM(v.cantidad * p.precio) AS total
    FROM ventas v
    JOIN productos p ON p.id = v.producto_id
    WHERE strftime('%Y-%m', v.fecha) = '2026-11'
    GROUP BY v.farmacia_id
),

promedio AS (
    SELECT AVG(total) AS valor
    FROM totales
)

SELECT totales.farmacia_id, totales.total, promedio.valor
FROM totales, promedio
WHERE totales.total > promedio.valor;

