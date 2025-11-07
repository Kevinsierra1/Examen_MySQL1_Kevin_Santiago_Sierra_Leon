DROP DATABASE IF EXISTS campus_pizza;
CREATE DATABASE campus_pizza; 
USE campus_pizza;

CREATE TABLE IF NOT EXISTS productos (
    id_producto INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(255),
    tipo ENUM('Pizza', 'Panzarotti', 'Bebida', 'Postre', 'Otro') NOT NULL,
    precio DECIMAL(10, 2) NOT NULL,
    descripcion TEXT,
    ingredientes TEXT
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS ingredientes (
    id_ingrediente INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(255),
    descripcion TEXT
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS adiciones (
    id_adicion INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(255),
    precio_extra DECIMAL(10, 2)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS combos (
    id_combo INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(255),
    descripcion TEXT,
    precio DECIMAL(10, 2)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS clientes (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(255),
    direccion VARCHAR(255),
    telefono VARCHAR(20),
    correo VARCHAR(100)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS pedidos (
    id_pedido INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT,
    fecha DATETIME,
    tipo_pedido ENUM('En el lugar', 'Para llevar') NOT NULL,
    estado ENUM('Pendiente', 'Entregado', 'Cancelado','En camino') NOT NULL,
    FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS detalle_pedido (
    id_detalle INT AUTO_INCREMENT PRIMARY KEY,
    id_pedido INT,
    id_producto INT,
    cantidad INT,
    precio_unitario DECIMAL(10, 2),
    FOREIGN KEY (id_pedido) REFERENCES pedidos(id_pedido),
    FOREIGN KEY (id_producto) REFERENCES productos(id_producto)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS producto_adicion (
    id_producto INT,
    id_adicion INT,
    PRIMARY KEY (id_producto, id_adicion),
    FOREIGN KEY (id_producto) REFERENCES productos(id_producto),
    FOREIGN KEY (id_adicion) REFERENCES adiciones(id_adicion)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS combo_producto (
    id_combo INT,
    id_producto INT,
    PRIMARY KEY (id_combo, id_producto),
    FOREIGN KEY (id_combo) REFERENCES combos(id_combo),
    FOREIGN KEY (id_producto) REFERENCES productos(id_producto)
) ENGINE=InnoDB;

INSERT INTO clientes (nombre, direccion, telefono, correo) VALUES
('Juan Pérez', 'Calle 10 #45-20', '3001234567', 'sebastian@gmail.com'),
('María López', 'Carrera 7 #15-80', '3019876543', 'camila@gmail.com'),
('Carlos Díaz', 'Av. Siempre Viva 123', '3024567890', 'valeriav@gmail.com'),
('Ana Torres', 'Calle 20 #30-55', '3049988776', 'kevin.sierra@gmail.com'),
('Luis Gómez', 'Carrera 50 #12-34', '3056677889', 'alfonso.delgado@gmail.com');


INSERT INTO productos (nombre, tipo, precio, descripcion) VALUES
('Pizza Margarita', 'Pizza', 28000, 'Tomate, mozzarella y albahaca fresca'),
('Pizza Hawaiana', 'Pizza', 30000, 'Jamón, piña y queso mozzarella'),
('Pizza Pepperoni', 'Pizza', 32000, 'Pepperoni y queso mozzarella'),
('Bebida Gaseosa', 'Bebida', 5000, 'Gaseosa de 400ml'),
('Jugo Natural', 'Bebida', 7000, 'Jugo de fruta natural'),
('Pizza Vegetariana', 'Pizza', 31000, 'Pimientos, champiñones y cebolla'),
('Calzone', 'Pizza', 27000, 'Masa rellena de jamón y queso');


INSERT INTO ingredientes (nombre, descripcion) VALUES
('Queso Mozzarella', 'Queso fundido'),
('Salsa de Tomate', 'Base de pizza'),
('Jamón', 'Jamón de cerdo'),
('Piña', 'Piña en trozos'),
('Pepperoni', 'Rodajas de salami picante'),
('Tocineta', 'Tiras de tocineta frita'),
('Champiñones', 'Hongos frescos laminados'),
('Cebolla', 'Cebolla blanca en rodajas'),
('Albahaca', 'Hojas frescas de albahaca'),
('Aceitunas', 'Aceitunas negras sin hueso');


INSERT INTO adiciones (nombre, precio_extra) VALUES
('Extra Queso', 3000),
('Tocineta', 3500),
('Aceitunas', 2000),
('Champiñones', 2500),
('Jamón Extra', 3000);


INSERT INTO combos (nombre, descripcion, precio) VALUES
('Combo Familiar', '2 pizzas grandes + 1 bebida 1.5L', 65000),
('Combo Pareja', '1 pizza mediana + 2 bebidas personales', 40000),
('Combo Individual', '1 porción de pizza + 1 bebida', 18000);


INSERT INTO combo_producto (id_combo, id_producto) VALUES
(1, 1), (1, 2), (1, 6),
(2, 3), (2, 6),
(3, 1), (3, 6);


INSERT INTO pedidos (id_cliente, fecha, tipo_pedido, estado) VALUES
(1, NOW(), 'Para llevar', 'Entregado'),
(2, NOW(), 'En el lugar', 'Pendiente'),
(3, NOW(), 'Para llevar', 'En camino'),
(4, NOW(), 'Para llevar', 'Entregado'),
(5, NOW(), 'En el lugar', 'Cancelado');


INSERT INTO detalle_pedido (id_pedido, id_producto, cantidad, precio_unitario) VALUES
(1, 1, 1, 28000),
(1, 6, 2, 5000),
(2, 2, 1, 30000),
(3, 3, 2, 32000),
(4, 4, 1, 25000),
(4, 6, 1, 5000),
(5, 5, 1, 8000);

INSERT INTO producto_adicion (id_producto, id_adicion) VALUES
(1, 1),
(1, 3),
(2, 2),
(3, 1),
(3, 4);

SELECT 
    p.nombre AS producto,
    p.tipo,
    SUM(d.cantidad) AS total_vendidos
FROM detalle_pedido d
JOIN productos p ON d.id_producto = p.id_producto
GROUP BY p.id_producto, p.tipo
ORDER BY total_vendidos DESC;

SELECT c.nombre AS combo, COUNT(dp.id_pedido) AS veces_vendido, SUM(c.precio) AS ingresos
FROM detalle_pedido dp
JOIN productos p ON dp.id_producto = p.id_producto
JOIN combo_producto cp ON p.id_producto = cp.id_producto
JOIN combos c ON cp.id_combo = c.id_combo
GROUP BY c.id_combo;

SELECT tipo_pedido, COUNT(*) AS total_pedidos
FROM pedidos
GROUP BY tipo_pedido;

SELECT a.nombre, COUNT(pa.id_adicion) AS veces_usada
FROM producto_adicion pa
JOIN adiciones a ON pa.id_adicion = a.id_adicion
GROUP BY a.id_adicion
ORDER BY veces_usada DESC;

SELECT p.tipo, SUM(dp.cantidad) AS total_vendidos
FROM detalle_pedido dp
JOIN productos p ON dp.id_producto = p.id_producto
GROUP BY p.tipo;

SELECT c.nombre, AVG(dp.cantidad) AS promedio_pizzas
FROM pedidos pe
JOIN detalle_pedido dp ON pe.id_pedido = dp.id_pedido
JOIN productos p ON dp.id_producto = p.id_producto
JOIN clientes c ON pe.id_cliente = c.id_cliente
WHERE p.tipo = 'Pizza'
GROUP BY c.id_cliente;

SELECT DAYNAME(fecha) AS dia_semana, SUM(dp.cantidad * dp.precio_unitario) AS total_ventas
FROM pedidos pe
JOIN detalle_pedido dp ON pe.id_pedido = dp.id_pedido
GROUP BY dia_semana
ORDER BY total_ventas DESC;

SELECT SUM(dp.cantidad) AS total_panzarottis_con_extra_queso
FROM detalle_pedido dp
JOIN productos p ON dp.id_producto = p.id_producto
JOIN producto_adicion pa ON p.id_producto = pa.id_producto
JOIN adiciones a ON pa.id_adicion = a.id_adicion
WHERE p.tipo = 'Pizza' AND a.nombre LIKE '%queso%';

SELECT DISTINCT pe.id_pedido
FROM pedidos pe
JOIN detalle_pedido dp ON pe.id_pedido = dp.id_pedido
JOIN combo_producto cp ON dp.id_producto = cp.id_producto
JOIN productos p ON cp.id_producto = p.id_producto
WHERE p.tipo = 'Bebida';

SELECT c.nombre, COUNT(p.id_pedido) AS pedidos_realizados
FROM pedidos p
JOIN clientes c ON p.id_cliente = c.id_cliente
WHERE p.fecha >= DATE_SUB(CURDATE(), INTERVAL 1 MONTH)
GROUP BY c.id_cliente
HAVING pedidos_realizados > 5;

SELECT p.tipo, SUM(dp.cantidad * dp.precio_unitario) AS total_ingresos
FROM detalle_pedido dp
JOIN productos p ON dp.id_producto = p.id_producto
WHERE p.tipo IN ('Bebida', 'Postre', 'Otro')
GROUP BY p.tipo;

SELECT AVG(num_adiciones) AS promedio_adiciones_por_pedido
FROM (
    SELECT pe.id_pedido, COUNT(pa.id_adicion) AS num_adiciones
    FROM pedidos pe
    JOIN detalle_pedido dp ON pe.id_pedido = dp.id_pedido
    JOIN producto_adicion pa ON dp.id_producto = pa.id_producto
    GROUP BY pe.id_pedido) AS sub;

SELECT COUNT(DISTINCT dp.id_pedido) AS total_combos_vendidos
FROM detalle_pedido dp
JOIN combo_producto cp ON dp.id_producto = cp.id_producto
JOIN pedidos pe ON dp.id_pedido = pe.id_pedido
WHERE pe.fecha >= DATE_SUB(CURDATE(), INTERVAL 1 MONTH);

SELECT c.nombre
FROM pedidos p
JOIN clientes c ON p.id_cliente = c.id_cliente
GROUP BY c.id_cliente
HAVING SUM(p.tipo_pedido = 'Para llevar') > 0 
   AND SUM(p.tipo_pedido = 'En el lugar') > 0;
   
SELECT COUNT(DISTINCT pa.id_producto) AS productos_personalizados
FROM producto_adicion pa;

SELECT pe.id_pedido, COUNT(DISTINCT dp.id_producto) AS productos_diferentes
FROM pedidos pe
JOIN detalle_pedido dp ON pe.id_pedido = dp.id_pedido
GROUP BY pe.id_pedido
HAVING productos_diferentes > 3;

SELECT AVG(total_diario) AS promedio_ingresos_por_dia
FROM (
    SELECT DATE(fecha) AS dia, SUM(dp.cantidad * dp.precio_unitario) AS total_diario
    FROM pedidos pe
    JOIN detalle_pedido dp ON pe.id_pedido = dp.id_pedido
    GROUP BY dia) AS sub;
select c.nombre    
FROM clientes c
JOIN pedidos pe ON c.id_cliente = pe.id_cliente
LEFT JOIN detalle_pedido dp ON pe.id_pedido = dp.id_pedido
LEFT JOIN productos p ON dp.id_producto = p.id_producto
LEFT JOIN producto_adicion pa ON p.id_producto = pa.id_producto
WHERE p.tipo = 'Pizza'
GROUP BY c.id_cliente
HAVING (COUNT(DISTINCT pa.id_adicion) / COUNT(DISTINCT pe.id_pedido)) > 0.5;

SELECT 
  (SUM(CASE WHEN p.tipo IN ('Bebida','Postre','Otro') THEN dp.cantidad * dp.precio_unitario ELSE 0 END) /
   SUM(dp.cantidad * dp.precio_unitario)) * 100 AS porcentaje_no_elaborados
FROM detalle_pedido dp
JOIN productos p ON dp.id_producto = p.id_producto;


SELECT DAYNAME(fecha) AS dia_semana, COUNT(*) AS pedidos_para_llevar
FROM pedidos
WHERE tipo_pedido = 'Para llevar'
GROUP BY dia_semana
ORDER BY pedidos_para_llevar DESC
LIMIT 1;