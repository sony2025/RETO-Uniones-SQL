--En pgAdmin:
SELECT * FROM public.usuarios
ORDER BY usuario_id ASC; 

-- Creación de la tabla usuarios
CREATE TABLE usuarios (
    usuario_id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);

-- Inserción de algunos datos iniciales
INSERT INTO usuarios (nombre, email) VALUES
('Juan Pérez', 'juan@example.com'),
('María Gómez', 'maria@example.com'),
('Carlos Rodríguez', 'carlos@example.com');

SELECT * FROM public.productos
ORDER BY producto_id ASC; 

-- Creación de la tabla productos
CREATE TABLE productos (
    producto_id SERIAL PRIMARY KEY,
    nombre_producto VARCHAR(100) NOT NULL,
    precio DECIMAL(10, 2) NOT NULL
);

-- Inserción de algunos datos iniciales
INSERT INTO productos (nombre_producto, precio) VALUES
('Laptop', 1200.00),
('Teléfono', 500.00),
('Tablet', 300.00);

SELECT * FROM public.ventas
ORDER BY venta_id ASC; 

-- Creación de la tabla ventas
CREATE TABLE ventas (
    venta_id SERIAL PRIMARY KEY,
    usuario_id INTEGER REFERENCES usuarios(usuario_id),
    producto_id INTEGER REFERENCES productos(producto_id),
    cantidad INTEGER NOT NULL,
    fecha_venta DATE NOT NULL
);

-- Inserción de algunos datos iniciales
INSERT INTO ventas (usuario_id, producto_id, cantidad, fecha_venta) VALUES
(1, 1, 2, '2023-01-10'),
(2, 2, 1, '2023-01-11'),
(3, NULL, 3, '2023-01-12'),
(NULL, 3, 1, '2023-01-13');