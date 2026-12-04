IF DB_ID('CoffeShopIntegrador') IS NULL
    CREATE DATABASE CoffeShopIntegrador;
GO
USE CoffeShopIntegrador;
GO
SET XACT_ABORT ON;
IF DB_NAME() = 'CoffeShopIntegrador'
   AND OBJECT_ID('dbo.Producto') IS NULL
   AND OBJECT_ID('dbo.Venta') IS NULL
   AND OBJECT_ID('dbo.DetalleVenta') IS NULL
BEGIN
    BEGIN TRANSACTION;
    CREATE TABLE dbo.Producto (
        codigo VARCHAR(20) PRIMARY KEY,
        nombre NVARCHAR(80) NOT NULL,
        precio DECIMAL(18,2) NOT NULL CHECK (precio > 0)
    );

    CREATE TABLE dbo.Venta (
        folio BIGINT IDENTITY(1,1) PRIMARY KEY,
        fecha DATETIME2(7) NOT NULL,
        efectivo DECIMAL(18,2) NOT NULL CHECK (efectivo >= 0)
    );

    CREATE TABLE dbo.DetalleVenta (
        folio BIGINT NOT NULL REFERENCES Venta(folio),
        renglon INT NOT NULL CHECK (renglon > 0),
        codigo VARCHAR(20) NOT NULL REFERENCES Producto(codigo),
        nombreVendido NVARCHAR(80) NOT NULL,
        cantidad INT NOT NULL CHECK (cantidad > 0),
        precioUnitario DECIMAL(18,2) NOT NULL CHECK (precioUnitario > 0),
        PRIMARY KEY (folio, renglon),
        UNIQUE (folio, codigo)
    );

    INSERT INTO Producto (codigo, nombre, precio) VALUES ('P001', N'Café americano', 25.00);
    INSERT INTO Producto (codigo, nombre, precio) VALUES ('P002', N'Café con leche', 30.00);
    INSERT INTO Producto (codigo, nombre, precio) VALUES ('P003', N'Té', 20.00);
    INSERT INTO Producto (codigo, nombre, precio) VALUES ('P004', N'Sándwich', 45.00);
    INSERT INTO Producto (codigo, nombre, precio) VALUES ('P005', N'Muffin', 28.00);
    INSERT INTO Producto (codigo, nombre, precio) VALUES ('P006', N'Agua', 18.00);

    INSERT INTO Venta (fecha, efectivo) VALUES ('2026-10-02T16:45:00.2525844', 150.00);
    INSERT INTO Venta (fecha, efectivo) VALUES ('2026-10-02T16:50:46.4227316', 500.00);

    INSERT INTO DetalleVenta (folio, renglon, codigo, nombreVendido, cantidad, precioUnitario) VALUES (1, 1, 'P001', N'Café americano', 4, 25.00);
    INSERT INTO DetalleVenta (folio, renglon, codigo, nombreVendido, cantidad, precioUnitario) VALUES (2, 1, 'P002', N'Café con leche', 1, 30.00);
    INSERT INTO DetalleVenta (folio, renglon, codigo, nombreVendido, cantidad, precioUnitario) VALUES (2, 2, 'P004', N'Sándwich', 1, 45.00);
    COMMIT TRANSACTION;
END;
GO
