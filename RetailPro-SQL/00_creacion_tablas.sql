
CREATE DATABASE RetailPro;
GO

USE RetailPro;
GO

-- TABLA CLIENTES
CREATE TABLE clientes (
    id_cliente INT IDENTITY(1,1) PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    email VARCHAR(150),
    telefono VARCHAR(30)
);
GO

-- TABLA PRODUCTOS
CREATE TABLE productos (
    id_producto INT IDENTITY(1,1) PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    categoria VARCHAR(100),
    precio DECIMAL(10,2) NOT NULL
);
GO

-- TABLA VENTAS
CREATE TABLE ventas (
    id_venta INT IDENTITY(1,1) PRIMARY KEY,
    id_cliente INT NOT NULL,
    fecha DATE NOT NULL,
    total DECIMAL(12,2) NOT NULL,
    CONSTRAINT fk_ventas_clientes
    FOREIGN KEY (id_cliente)
    REFERENCES clientes(id_cliente)
);
GO

-- TABLA DETALLE_VENTAS
CREATE TABLE detalle_ventas (
    id_detalle INT IDENTITY(1,1) PRIMARY KEY,
    id_venta INT NOT NULL,
    id_producto INT NOT NULL,
    cantidad INT NOT NULL,
    precio_unitario DECIMAL(10,2) NOT NULL,
    CONSTRAINT fk_detalle_ventas
    FOREIGN KEY (id_venta)
    REFERENCES ventas(id_venta),
    CONSTRAINT fk_detalle_productos
    FOREIGN KEY (id_producto)
    REFERENCES productos(id_producto)
);
GO
