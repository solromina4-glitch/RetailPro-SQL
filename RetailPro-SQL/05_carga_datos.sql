
USE RetailPro;
GO

-- CLIENTES
INSERT INTO clientes (nombre, apellido, email, telefono)
VALUES
('Juan', 'Perez', 'juan@gmail.com', '111111'),
('Maria', 'Gomez', 'maria@gmail.com', '222222'),
('Carlos', 'Lopez', 'carlos@gmail.com', '333333'),
('Ana', 'Martinez', 'ana@gmail.com', '444444'),
('Lucia', 'Fernandez', 'lucia@gmail.com', '555555');

-- PRODUCTOS
INSERT INTO productos (nombre, categoria, precio)
VALUES
('Notebook', 'Tecnologia', 850000),
('Mouse', 'Accesorios', 15000),
('Teclado', 'Accesorios', 25000),
('Monitor', 'Tecnologia', 220000),
('Auriculares', 'Audio', 45000),
('Impresora', 'Tecnologia', 180000),
('Webcam', 'Accesorios', 60000);

-- VENTAS
INSERT INTO ventas (id_cliente, fecha, total)
VALUES
(1, '20260110', 880000),
(2, '20260115', 25000),
(1, '20260205', 220000),
(3, '20260212', 45000),
(4, '20260303', 850000),
(2, '20260315', 60000),
(5, '20260401', 180000),
(3, '20260410', 15000),
(1, '20260505', 25000),
(4, '20260520', 220000);

-- DETALLE DE VENTAS
INSERT INTO detalle_ventas
(id_venta, id_producto, cantidad, precio_unitario)
VALUES
(1, 1, 1, 850000),
(1, 2, 2, 15000),
(2, 3, 1, 25000),
(3, 4, 1, 220000),
(4, 5, 1, 45000),
(5, 1, 1, 850000),
(6, 7, 1, 60000),
(7, 6, 1, 180000),
(8, 2, 1, 15000),
(9, 3, 1, 25000),
(10, 4, 1, 220000);
GO

-- COMPROBAR LOS DATOS
SELECT * FROM clientes;
SELECT * FROM productos;
SELECT * FROM ventas;
SELECT * FROM detalle_ventas;
