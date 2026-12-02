-- Datos INVENTADOS para practicar SQL (no son de ninguna empresa real).

DROP TABLE IF EXISTS ventas;
DROP TABLE IF EXISTS productos;
DROP TABLE IF EXISTS farmacias;

CREATE TABLE farmacias (
    id      INTEGER PRIMARY KEY,
    nombre  TEXT NOT NULL,
    ciudad  TEXT NOT NULL
);

CREATE TABLE productos (
    id         INTEGER PRIMARY KEY,
    nombre     TEXT NOT NULL,
    categoria  TEXT NOT NULL,
    precio     REAL NOT NULL
);

CREATE TABLE ventas (
    id           INTEGER PRIMARY KEY,
    fecha        TEXT NOT NULL,     -- AAAA-MM-DD
    farmacia_id  INTEGER NOT NULL REFERENCES farmacias(id),
    producto_id  INTEGER NOT NULL REFERENCES productos(id),
    cantidad     INTEGER NOT NULL
);

INSERT INTO farmacias VALUES
    (1, 'Farmacia Centro', 'Guadalajara'),
    (2, 'Farmacia Andares', 'Zapopan'),
    (3, 'Farmacia Jardín', 'Tlaquepaque'),
    (4, 'Farmacia Plaza', 'Tonalá');

INSERT INTO productos VALUES
    (1, 'Paracetamol 500 mg', 'Analgésicos', 45.00),
    (2, 'Ibuprofeno 400 mg', 'Analgésicos', 62.00),
    (3, 'Loratadina 10 mg', 'Antialérgicos', 88.00),
    (4, 'Omeprazol 20 mg', 'Digestivos', 120.00),
    (5, 'Vitamina C 1 g', 'Vitaminas', 95.00),
    (6, 'Suero oral', 'Hidratación', 28.00);

INSERT INTO ventas (fecha, farmacia_id, producto_id, cantidad) VALUES
    ('2026-09-02', 1, 1, 11),
    ('2026-09-02', 1, 1, 14),
    ('2026-09-02', 1, 5, 7),
    ('2026-09-03', 1, 5, 11),
    ('2026-09-04', 1, 3, 15),
    ('2026-09-05', 1, 4, 17),
    ('2026-09-06', 3, 1, 9),
    ('2026-09-07', 4, 4, 7),
    ('2026-09-08', 2, 1, 10),
    ('2026-09-08', 2, 6, 12),
    ('2026-09-10', 3, 4, 3),
    ('2026-09-10', 3, 5, 10),
    ('2026-09-12', 3, 1, 8),
    ('2026-09-12', 4, 3, 3),
    ('2026-09-14', 1, 1, 7),
    ('2026-09-15', 4, 5, 5),
    ('2026-09-18', 3, 1, 9),
    ('2026-09-18', 4, 4, 4),
    ('2026-09-19', 2, 1, 11),
    ('2026-09-19', 2, 4, 2),
    ('2026-09-19', 3, 6, 4),
    ('2026-09-19', 4, 1, 7),
    ('2026-09-27', 2, 5, 3),
    ('2026-10-01', 3, 4, 6),
    ('2026-10-03', 2, 1, 7),
    ('2026-10-03', 2, 1, 7),
    ('2026-10-03', 2, 5, 13),
    ('2026-10-04', 1, 5, 13),
    ('2026-10-05', 4, 1, 3),
    ('2026-10-06', 1, 3, 6),
    ('2026-10-06', 3, 5, 3),
    ('2026-10-09', 4, 2, 6),
    ('2026-10-10', 1, 5, 5),
    ('2026-10-10', 3, 6, 7),
    ('2026-10-13', 3, 4, 3),
    ('2026-10-14', 2, 1, 14),
    ('2026-10-15', 4, 4, 7),
    ('2026-10-16', 1, 3, 14),
    ('2026-10-16', 2, 5, 10),
    ('2026-10-16', 2, 6, 14),
    ('2026-10-16', 3, 1, 5),
    ('2026-10-19', 1, 3, 16),
    ('2026-10-22', 4, 4, 3),
    ('2026-10-23', 1, 2, 5),
    ('2026-10-23', 2, 3, 13),
    ('2026-10-23', 4, 4, 5),
    ('2026-10-24', 3, 2, 7),
    ('2026-10-25', 3, 3, 4),
    ('2026-10-26', 2, 3, 8),
    ('2026-10-28', 4, 5, 4),
    ('2026-10-29', 3, 6, 6),
    ('2026-11-01', 1, 2, 15),
    ('2026-11-01', 1, 4, 20),
    ('2026-11-01', 3, 5, 4),
    ('2026-11-03', 4, 2, 2),
    ('2026-11-06', 1, 3, 11),
    ('2026-11-06', 3, 1, 7),
    ('2026-11-07', 2, 1, 6),
    ('2026-11-08', 1, 6, 9),
    ('2026-11-09', 3, 3, 11),
    ('2026-11-13', 2, 1, 12),
    ('2026-11-13', 2, 4, 10),
    ('2026-11-13', 3, 2, 12),
    ('2026-11-15', 2, 6, 13),
    ('2026-11-16', 4, 1, 2),
    ('2026-11-16', 4, 4, 5),
    ('2026-11-16', 4, 6, 3),
    ('2026-11-17', 4, 1, 4),
    ('2026-11-18', 1, 3, 20),
    ('2026-11-18', 3, 1, 7),
    ('2026-11-19', 1, 3, 7),
    ('2026-11-20', 3, 1, 3),
    ('2026-11-20', 3, 1, 3),
    ('2026-11-21', 2, 4, 3),
    ('2026-11-24', 4, 3, 5),
    ('2026-11-28', 3, 2, 11),
    ('2026-11-28', 4, 4, 7);
