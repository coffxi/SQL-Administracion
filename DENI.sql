CREATE DATABASE DADM_ESPERANZA;
USE DADM_ESPERANZA;

//Recuerda ejecutar cada línea seleccionando y presionando enter

/* Instrucciones DDL */
CREATE TABLE DADM_SUCURSAL
(
ID_Sucursal INT PRIMARY KEY not null,
Nombre_Suc VARCHAR (15),
Direccion_Suc VARCHAR (15),
Telefono_Suc VARCHAR (15),
Distrito VARCHAR (15)
);

CREATE TABLE DADM_EMPLEADO
(
ID_Empleado INT PRIMARY KEY not null,
Nombre_Emp VARCHAR (15),
Edad INT,
Sexo VARCHAR (1),
Puesto VARCHAR (10),
FK_ID_Sucursal INT FOREIGN KEY REFERENCES DADM_SUCURSAL(ID_Sucursal)
);

CREATE TABLE DADM_PROVEEDOR
(
ID_Proveedor INT PRIMARY KEY not null,
Nombre_Prov VARCHAR (15),
Telefono_Prov VARCHAR (15),
Empresa VARCHAR (15),
RFC_Proveedor VARCHAR (13)
);

CREATE TABLE DADM_PRODUCTO
(
ID_Producto INT PRIMARY KEY not null,
Nombre_Prod VARCHAR (15),
Caducidad VARCHAR (7),
Lote VARCHAR (5),
Stock int,
Precio_Venta int,
Precio_Compra int
);

CREATE TABLE DADM_VENTA
(
ID_Venta INT PRIMARY KEY not null,
Fecha_Venta VARCHAR (7),
FK_ID_EMP INT FOREIGN KEY REFERENCES DADM_EMPLEADO(ID_Empleado)
);

CREATE TABLE DADM_PRODUCTO_VENDIDO
(
Cantidad_V int,
FK_ID_Venta INT FOREIGN KEY REFERENCES DADM_VENTA(ID_Venta),
FK_ID_Producto INT FOREIGN KEY REFERENCES DADM_Producto(ID_Producto),
FK_ID_Emp2 INT FOREIGN KEY REFERENCES DADM_EMPLEADO(ID_Empleado)
);

CREATE TABLE DADM_COMPRA
(
ID_Compra INT PRIMARY KEY not null,
Fecha_Compra VARCHAR (7),
FK_ID_Prov INT FOREIGN KEY REFERENCES DADM_Proveedor(ID_Proveedor),
FK_ID_Emp3 INT FOREIGN KEY REFERENCES DADM_EMPLEADO(ID_Empleado)
);

CREATE TABLE DADM_PRODUCTO_COMPRADO
(
Cantidad_C int,
FK_ID_Compra INT FOREIGN KEY REFERENCES DADM_COMPRA(ID_Compra),
FK_ID_Producto2 INT FOREIGN KEY REFERENCES DADM_Producto(ID_Producto),
FK_ID_Prov INT FOREIGN KEY REFERENCES DADM_Proveedor(ID_Proveedor),
FK_ID_Emp4 INT FOREIGN KEY REFERENCES DADM_EMPLEADO(ID_Empleado)
);

SELECT * FROM DADM_SUCURSAL;
SELECT * FROM DADM_EMPLEADO;
SELECT * FROM DADM_PROVEEDOR;
SELECT * FROM DADM_PRODUCTO;
SELECT * FROM DADM_VENTA;
SELECT * FROM DADM_PRODUCTO_VENDIDO;
SELECT * FROM DADM_COMPRA;
SELECT * FROM DADM_PRODUCTO_COMPRADO;


/* Instrucciones DML */
INSERT INTO DADM_SUCURSAL (ID_Sucursal, Nombre_Suc, Direccion_Suc, Telefono_Suc, Distrito) VALUES
(1, 'Sucursal A', 'Av. Sol 123', '555-1234', 'Centro'),
(2, 'Sucursal B', 'Calle Luna 4', '555-5678', 'Norte'),
(3, 'Sucursal C', 'Paseo Rio 5', '555-9101', 'Sur');
SELECT * FROM DADM_SUCURSAL;
-- Insertar registros en la tabla DADM_EMPLEADO
INSERT INTO DADM_EMPLEADO (ID_Empleado, Nombre_Emp, Edad, Sexo, Puesto, FK_ID_Sucursal) VALUES
(1, 'Ana Garcia', 30, 'F', 'Gerente', 1),
(2, 'Luis Mtz', 25, 'M', 'Cajero', 2),
(3, 'Sara Lopez', 28, 'F', 'Vendedor', 3);
SELECT * FROM DADM_EMPLEADO;
-- Insertar registros en la tabla DADM_PROVEEDOR
INSERT INTO DADM_PROVEEDOR (ID_Proveedor, Nombre_Prov, Telefono_Prov, Empresa, RFC_Proveedor) VALUES
(1, 'Carlos Diaz', '555-2233', 'ComercialA', 'RFC1234567890'),
(2, 'Laura Mndz', '555-3344', 'DistB', 'RFC9876543210'),
(3, 'Miguel Snchz', '555-4455', 'ImportC', 'RFC5678901234');
SELECT * FROM DADM_PROVEEDOR;
-- Insertar registros en la tabla DADM_PRODUCTO
INSERT INTO DADM_PRODUCTO (ID_Producto, Nombre_Prod, Caducidad, Lote, Stock, Precio_Venta, Precio_Compra) VALUES
(1, 'ProdA', '2024-12', 'L001', 100, 50, 30),
(2, 'ProdB', '2025-06', 'L002', 200, 75, 55),
(3, 'ProdC', '2023-09', 'L003', 150, 60, 40);
SELECT * FROM DADM_PRODUCTO;
-- Insertar registros en la tabla DADM_VENTA
INSERT INTO DADM_VENTA (ID_Venta, Fecha_Venta, FK_ID_EMP) VALUES
(1, '2024-08', 1),
(2, '2024-07', 2),
(3, '2024-06', 3);
SELECT * FROM DADM_VENTA;
-- Insertar registros en la tabla DADM_PRODUCTO_VENDIDO
INSERT INTO DADM_PRODUCTO_VENDIDO (Cantidad_V, FK_ID_Venta, FK_ID_Producto, FK_ID_Emp2) VALUES
(10, 1, 1, 1),
(5, 2, 2, 2),
(20, 3, 3, 3);
SELECT * FROM DADM_PRODUCTO_VENDIDO;
-- Insertar registros en la tabla DADM_COMPRA
INSERT INTO DADM_COMPRA (ID_Compra, Fecha_Compra, FK_ID_Prov, FK_ID_Emp3) VALUES
(1, '2024-08', 1, 1),
(2, '2024-07', 2, 2),
(3, '2024-06', 3, 3);
SELECT * FROM DADM_COMPRA;
-- Insertar registros en la tabla DADM_PRODUCTO_COMPRADO
INSERT INTO DADM_PRODUCTO_COMPRADO (Cantidad_C, FK_ID_Compra, FK_ID_Producto2, FK_ID_Prov, FK_ID_Emp4) VALUES
(30, 1, 1, 1, 1),
(40, 2, 2, 2, 2),
(50, 3, 3, 3, 3);
SELECT * FROM DADM_PRODUCTO_COMPRADO;