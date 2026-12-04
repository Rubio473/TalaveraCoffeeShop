USE CoffeShopIntegrador;
GO
SET XACT_ABORT ON;
BEGIN TRANSACTION;
CREATE TABLE Categoria(id INT PRIMARY KEY,nombre NVARCHAR(80) NOT NULL UNIQUE);
GO
CREATE TABLE Subcategoria(id INT PRIMARY KEY,categoria INT NOT NULL REFERENCES Categoria(id),nombre NVARCHAR(80) NOT NULL, UNIQUE(categoria,nombre));
GO
ALTER TABLE Producto ADD activo INT DEFAULT 1 NOT NULL;
GO
ALTER TABLE Producto ADD subcategoria INT REFERENCES Subcategoria(id);
GO
ALTER TABLE Producto ADD presentacion VARCHAR(20) DEFAULT '' NOT NULL;
GO
ALTER TABLE Producto ADD imagen VARCHAR(250);
GO
ALTER TABLE Producto ADD existencia INT DEFAULT 0 NOT NULL CHECK(existencia>=0);
GO
ALTER TABLE Producto ADD minimo INT DEFAULT 0 NOT NULL CHECK(minimo>=0);
GO
ALTER TABLE Venta ADD pago VARCHAR(15) DEFAULT 'Efectivo' NOT NULL;
GO
ALTER TABLE Venta ADD descuento INT DEFAULT 0 NOT NULL;
GO
ALTER TABLE Venta ADD impuesto INT DEFAULT 0 NOT NULL;
GO
ALTER TABLE DetalleVenta ADD devuelto INT DEFAULT 0 NOT NULL CHECK(devuelto>=0 AND devuelto<=cantidad);
GO
CREATE TABLE Movimiento(id BIGINT IDENTITY(1,1) PRIMARY KEY,codigo VARCHAR(20) REFERENCES Producto(codigo),tipo VARCHAR(20),cantidad INT,fecha DATETIME2,folio BIGINT);
GO
CREATE TABLE Devolucion(id BIGINT IDENTITY(1,1) PRIMARY KEY,folio BIGINT REFERENCES Venta(folio),fecha DATETIME2,importe DECIMAL(18,2));
GO
CREATE TABLE RenglonDev(id BIGINT REFERENCES Devolucion(id),codigo VARCHAR(20) REFERENCES Producto(codigo),cantidad INT,importe DECIMAL(18,2),PRIMARY KEY(id,codigo));
GO
INSERT INTO Categoria VALUES(1,'Café');
GO
INSERT INTO Subcategoria VALUES(1,1,'Clásicos');
GO
INSERT INTO Subcategoria VALUES(2,1,'Especiales');
GO
INSERT INTO Categoria VALUES(2,'Tés');
GO
INSERT INTO Subcategoria VALUES(3,2,'Tés');
GO
INSERT INTO Subcategoria VALUES(4,2,'Tisanas');
GO
INSERT INTO Categoria VALUES(3,'Limonadas');
GO
INSERT INTO Subcategoria VALUES(5,3,'Clásicas');
GO
INSERT INTO Subcategoria VALUES(6,3,'Especiales');
GO
INSERT INTO Categoria VALUES(4,'Licuados');
GO
INSERT INTO Subcategoria VALUES(7,4,'Frutales');
GO
INSERT INTO Subcategoria VALUES(8,4,'Cremosos');
GO
INSERT INTO Categoria VALUES(5,'Extras');
GO
INSERT INTO Subcategoria VALUES(9,5,'Bebidas');
GO
INSERT INTO Subcategoria VALUES(10,5,'Cocina');
GO
INSERT INTO Categoria VALUES(6,'Desayunos');
GO
INSERT INTO Subcategoria VALUES(11,6,'Dulces');
GO
INSERT INTO Subcategoria VALUES(12,6,'Salados');
GO
INSERT INTO Categoria VALUES(7,'Antojitos');
GO
INSERT INTO Subcategoria VALUES(13,7,'De maíz');
GO
INSERT INTO Subcategoria VALUES(14,7,'De la casa');
GO
INSERT INTO Categoria VALUES(8,'Hamburguesas');
GO
INSERT INTO Subcategoria VALUES(15,8,'Clásicas');
GO
INSERT INTO Subcategoria VALUES(16,8,'Especiales');
GO
INSERT INTO Categoria VALUES(9,'Sándwiches');
GO
INSERT INTO Subcategoria VALUES(17,9,'Clásicos');
GO
INSERT INTO Subcategoria VALUES(18,9,'Especiales');
GO
INSERT INTO Categoria VALUES(10,'Guarniciones');
GO
INSERT INTO Subcategoria VALUES(19,10,'Verduras');
GO
INSERT INTO Subcategoria VALUES(20,10,'Complementos');
GO
INSERT INTO Categoria VALUES(11,'Pan dulce');
GO
INSERT INTO Subcategoria VALUES(21,11,'Individual');
GO
INSERT INTO Subcategoria VALUES(22,11,'Para compartir');
GO
INSERT INTO Categoria VALUES(12,'Galletas');
GO
INSERT INTO Subcategoria VALUES(23,12,'Sencillas');
GO
INSERT INTO Subcategoria VALUES(24,12,'Rellenas');
GO
INSERT INTO Categoria VALUES(13,'Pasteles');
GO
INSERT INTO Subcategoria VALUES(25,13,'Rebanadas');
GO
INSERT INTO Subcategoria VALUES(26,13,'Individuales');
GO
INSERT INTO Categoria VALUES(14,'Yogures');
GO
INSERT INTO Subcategoria VALUES(27,14,'Con fruta');
GO
INSERT INTO Subcategoria VALUES(28,14,'Con cereal');
GO
INSERT INTO Categoria VALUES(15,'Aguas frescas');
GO
INSERT INTO Subcategoria VALUES(29,15,'De fruta');
GO
INSERT INTO Subcategoria VALUES(30,15,'De temporada');
GO
INSERT INTO Categoria VALUES(16,'Jugos');
GO
INSERT INTO Subcategoria VALUES(31,16,'Simples');
GO
INSERT INTO Subcategoria VALUES(32,16,'Mixtos');
GO
INSERT INTO Categoria VALUES(17,'Ensaladas');
GO
INSERT INTO Subcategoria VALUES(33,17,'Chicas');
GO
INSERT INTO Subcategoria VALUES(34,17,'Grandes');
GO
INSERT INTO Categoria VALUES(18,'Tostadas');
GO
INSERT INTO Subcategoria VALUES(35,18,'Sencillas');
GO
INSERT INTO Subcategoria VALUES(36,18,'Especiales');
GO
INSERT INTO Categoria VALUES(19,'Postres');
GO
INSERT INTO Subcategoria VALUES(37,19,'Fríos');
GO
INSERT INTO Subcategoria VALUES(38,19,'Horneados');
GO
INSERT INTO Categoria VALUES(20,'Combos');
GO
INSERT INTO Subcategoria VALUES(39,20,'Individuales');
GO
INSERT INTO Subcategoria VALUES(40,20,'Para compartir');
GO
UPDATE Producto SET activo=0 WHERE codigo IN ('P001','P002','P003','P004','P005','P006');
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M001','Espresso',40.00,'Caliente',1,'imagenes/M001.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M001','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M002','Espresso Macchiato',45.00,'Caliente',1,'imagenes/M002.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M002','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M003','Espresso Americano',50.00,'Caliente',1,'imagenes/M003.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M003','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M004','Espresso Americano',50.00,'Frío',2,'imagenes/M004.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M004','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M005','Espresso Americano con leche',55.00,'Caliente',1,'imagenes/M005.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M005','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M006','Espresso Americano con leche',55.00,'Frío',2,'imagenes/M006.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M006','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M007','Cappuccino',60.00,'Caliente',1,'imagenes/M007.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M007','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M008','Cappuccino',67.00,'Frío',2,'imagenes/M008.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M008','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M009','Cappuccino',67.00,'Frapé',2,'imagenes/M009.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M009','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M010','Latte Macchiato',60.00,'Caliente',1,'imagenes/M010.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M010','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M011','Latte Macchiato',67.00,'Frío',2,'imagenes/M011.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M011','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M012','Latte Macchiato',67.00,'Frapé',2,'imagenes/M012.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M012','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M013','Macchiato Caramelo',72.00,'Caliente',1,'imagenes/M013.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M013','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M014','Macchiato Caramelo',78.00,'Frío',2,'imagenes/M014.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M014','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M015','Macchiato Caramelo',78.00,'Frapé',2,'imagenes/M015.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M015','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M016','Moka blanco',72.00,'Caliente',1,'imagenes/M016.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M016','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M017','Moka blanco',78.00,'Frío',2,'imagenes/M017.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M017','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M018','Moka blanco',78.00,'Frapé',2,'imagenes/M018.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M018','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M019','Moka oscuro',72.00,'Caliente',1,'imagenes/M019.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M019','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M020','Moka oscuro',78.00,'Frío',2,'imagenes/M020.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M020','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M021','Moka oscuro',78.00,'Frapé',2,'imagenes/M021.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M021','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M022','Lechero',58.00,'Caliente',1,'imagenes/M022.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M022','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M023','Lechero',65.00,'Frío',2,'imagenes/M023.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M023','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M024','Lechero',65.00,'Frapé',2,'imagenes/M024.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M024','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M025','Chai',70.00,'Caliente',1,'imagenes/M025.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M025','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M026','Chai',76.00,'Frío',2,'imagenes/M026.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M026','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M027','Chai',76.00,'Frapé',2,'imagenes/M027.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M027','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M028','Café Turco',70.00,'Caliente',1,'imagenes/M028.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M028','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M029','Dirty Chai',70.00,'Caliente',1,'imagenes/M029.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M029','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M030','Dirty Chai',75.00,'Frío',2,'imagenes/M030.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M030','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M031','Flat White',60.00,'Caliente',3,'imagenes/M031.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M031','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M032','Tisana Black Cherry',62.00,'Caliente',3,'imagenes/M032.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M032','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M033','Tisana Black Cherry',66.00,'Frío',4,'imagenes/M033.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M033','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M034','Tisana Sweet Tangerine',62.00,'Caliente',3,'imagenes/M034.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M034','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M035','Tisana Sweet Tangerine',66.00,'Frío',4,'imagenes/M035.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M035','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M036','Tisana Princess Peach',62.00,'Caliente',3,'imagenes/M036.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M036','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M037','Tisana Princess Peach',66.00,'Frío',4,'imagenes/M037.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M037','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M038','Tisana Mango Manila',62.00,'Caliente',3,'imagenes/M038.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M038','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M039','Tisana Mango Manila',66.00,'Frío',4,'imagenes/M039.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M039','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M040','Té negro',62.00,'Caliente',3,'imagenes/M040.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M040','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M041','Té negro',66.00,'Frío',4,'imagenes/M041.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M041','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M042','Té verde',62.00,'Caliente',3,'imagenes/M042.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M042','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M043','Té verde',66.00,'Frío',4,'imagenes/M043.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M043','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M044','Té de jengibre limón',65.00,'',3,'imagenes/M044.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M044','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M045','Matcha',68.00,'',4,'imagenes/M045.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M045','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M046','Limonada natural',55.00,'',5,'imagenes/M046.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M046','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M047','Fresa limón',60.00,'',6,'imagenes/M047.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M047','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M048','Agua de fresa',60.00,'',5,'imagenes/M048.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M048','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M049','Limonada con té negro',60.00,'',6,'imagenes/M049.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M049','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M050','Mictlán',65.00,'',5,'imagenes/M050.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M050','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M051','Miree',65.00,'',6,'imagenes/M051.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M051','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M052','Agua mineral para limonada',10.00,'',5,'imagenes/M052.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M052','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M053','Coco de fresa',77.00,'',8,'imagenes/M053.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M053','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M054','Choco plátano',77.00,'',7,'imagenes/M054.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M054','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M055','Plátano',77.00,'',8,'imagenes/M055.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M055','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M056','Carga de espresso',17.00,'',9,'imagenes/M056.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M056','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M057','Vaso de leche (250 ml)',50.00,'',10,'imagenes/M057.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M057','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M058','Leche de almendras',14.00,'',9,'imagenes/M058.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M058','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M059','Botella de agua mineral',47.00,'',10,'imagenes/M059.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M059','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M060','Leche deslactosada',47.00,'',9,'imagenes/M060.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M060','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M061','Panqueques',95.00,'',12,'imagenes/M061.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M061','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M062','Chilaquiles',167.00,'',11,'imagenes/M062.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M062','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M063','Entomatadas',187.00,'',12,'imagenes/M063.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M063','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M064','Enmoladas Tonantzin',224.00,'',11,'imagenes/M064.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M064','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M065','Molletes',147.00,'',12,'imagenes/M065.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M065','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M066','Tala Toast',89.00,'',11,'imagenes/M066.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M066','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M067','Huevos al gusto',138.00,'',12,'imagenes/M067.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M067','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M068','Omelette Chichotl',140.00,'',11,'imagenes/M068.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M068','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M069','Pa’ todos hay',260.00,'',14,'imagenes/M069.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M069','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M070','Guacamole Talavera',120.00,'',13,'imagenes/M070.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M070','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M071','Chalupitas',89.00,'',14,'imagenes/M071.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M071','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M072','Queso fundido',155.00,'',13,'imagenes/M072.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M072','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M073','Quesadillas Cinteotl',169.00,'',14,'imagenes/M073.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M073','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M074','Machete (1 guiso)',47.00,'',13,'imagenes/M074.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M074','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M075','Machete mixto',57.00,'',14,'imagenes/M075.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M075','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M076','Huarache',161.00,'',13,'imagenes/M076.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M076','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M077','Tlacoyos',120.00,'',14,'imagenes/M077.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M077','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M078','Cemita Talavera',125.00,'',13,'imagenes/M078.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M078','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M079','Cemita de milanesa',198.00,'',14,'imagenes/M079.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M079','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M080','Torta Waaj',125.00,'',13,'imagenes/M080.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M080','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M081','Enchiladas Kahlo',187.00,'',14,'imagenes/M081.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M081','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M082','Huevos poblanos',197.00,'',13,'imagenes/M082.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M082','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M083','Gorditas de chicharrón prensado',168.00,'',14,'imagenes/M083.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M083','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M084','Sándwich Pacamara',146.00,'',17,'imagenes/M084.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M084','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M085','Burger Tlicue',156.00,'',16,'imagenes/M085.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M085','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M086','Burger Tibor',197.00,'',15,'imagenes/M086.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M086','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M087','Orden de papas gajo',67.00,'',20,'imagenes/M087.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M087','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M088','Tortillas',20.00,'',19,'imagenes/M088.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M088','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M089','Totopos',17.00,'',20,'imagenes/M089.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M089','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M090','Frijoles',17.00,'',19,'imagenes/M090.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M090','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M091','Huevo',15.00,'',20,'imagenes/M091.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M091','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M092','Sirloin marinado extra',45.00,'',19,'imagenes/M092.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M092','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M093','Baño de mole',25.00,'',20,'imagenes/M093.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M093','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M094','Copa Xocotl',50.00,'',11,'imagenes/M094.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M094','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M095','Cazuela Tlali',110.00,'',12,'imagenes/M095.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M095','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M096','Cazuela Tletl',115.00,'',11,'imagenes/M096.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M096','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M097','Omelette Chilchilli',70.00,'',12,'imagenes/M097.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M097','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M098','Elotes asados',50.00,'',13,'imagenes/M098.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M098','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M099','Hamburguesa Kan',100.00,'',16,'imagenes/M099.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M099','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M100','Hamburguesa Tlaloc',140.00,'',15,'imagenes/M100.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M100','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M101','Cemita de embutidos',90.00,'',14,'imagenes/M101.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M101','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M102','Carne a la tampiqueña',150.00,'',13,'imagenes/M102.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M102','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M103','Tacos veganos al pastor',75.00,'',14,'imagenes/M103.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M103','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('M104','Tacos gobernador',90.00,'',13,'imagenes/M104.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('M104','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B104','Pan de canela (chico)',25,'',21,'imagenes/B104.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B104','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B105','Pan de canela (grande)',37,'',22,'imagenes/B105.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B105','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B106','Pan de vainilla (chico)',28,'',21,'imagenes/B106.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B106','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B107','Pan de vainilla (grande)',40,'',22,'imagenes/B107.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B107','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B108','Pan de chocolate (chico)',31,'',21,'imagenes/B108.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B108','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B109','Pan de chocolate (grande)',43,'',22,'imagenes/B109.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B109','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B110','Pan de nuez (chico)',34,'',21,'imagenes/B110.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B110','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B111','Pan de nuez (grande)',46,'',22,'imagenes/B111.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B111','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B112','Galleta de avena (chico)',25,'',23,'imagenes/B112.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B112','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B113','Galleta de avena (grande)',37,'',24,'imagenes/B113.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B113','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B114','Galleta de coco (chico)',28,'',23,'imagenes/B114.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B114','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B115','Galleta de coco (grande)',40,'',24,'imagenes/B115.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B115','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B116','Galleta de chocolate (chico)',31,'',23,'imagenes/B116.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B116','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B117','Galleta de chocolate (grande)',43,'',24,'imagenes/B117.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B117','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B118','Galleta de limón (chico)',34,'',23,'imagenes/B118.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B118','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B119','Galleta de limón (grande)',46,'',24,'imagenes/B119.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B119','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B120','Pastel de vainilla (chico)',25,'',25,'imagenes/B120.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B120','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B121','Pastel de vainilla (grande)',37,'',26,'imagenes/B121.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B121','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B122','Pastel de chocolate (chico)',28,'',25,'imagenes/B122.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B122','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B123','Pastel de chocolate (grande)',40,'',26,'imagenes/B123.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B123','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B124','Pastel de fresa (chico)',31,'',25,'imagenes/B124.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B124','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B125','Pastel de fresa (grande)',43,'',26,'imagenes/B125.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B125','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B126','Pastel de zanahoria (chico)',34,'',25,'imagenes/B126.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B126','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B127','Pastel de zanahoria (grande)',46,'',26,'imagenes/B127.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B127','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B128','Yogur de fresa (chico)',25,'',27,'imagenes/B128.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B128','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B129','Yogur de fresa (grande)',37,'',28,'imagenes/B129.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B129','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B130','Yogur de mango (chico)',28,'',27,'imagenes/B130.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B130','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B131','Yogur de mango (grande)',40,'',28,'imagenes/B131.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B131','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B132','Yogur de durazno (chico)',31,'',27,'imagenes/B132.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B132','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B133','Yogur de durazno (grande)',43,'',28,'imagenes/B133.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B133','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B134','Yogur de plátano (chico)',34,'',27,'imagenes/B134.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B134','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B135','Yogur de plátano (grande)',46,'',28,'imagenes/B135.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B135','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B136','Agua de jamaica (chico)',25,'',29,'imagenes/B136.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B136','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B137','Agua de jamaica (grande)',37,'',30,'imagenes/B137.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B137','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B138','Agua de tamarindo (chico)',28,'',29,'imagenes/B138.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B138','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B139','Agua de tamarindo (grande)',40,'',30,'imagenes/B139.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B139','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B140','Agua de horchata (chico)',31,'',29,'imagenes/B140.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B140','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B141','Agua de horchata (grande)',43,'',30,'imagenes/B141.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B141','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B142','Agua de pepino (chico)',34,'',29,'imagenes/B142.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B142','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B143','Agua de pepino (grande)',46,'',30,'imagenes/B143.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B143','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B144','Jugo de naranja (chico)',25,'',31,'imagenes/B144.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B144','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B145','Jugo de naranja (grande)',37,'',32,'imagenes/B145.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B145','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B146','Jugo de piña (chico)',28,'',31,'imagenes/B146.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B146','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B147','Jugo de piña (grande)',40,'',32,'imagenes/B147.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B147','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B148','Jugo de manzana (chico)',31,'',31,'imagenes/B148.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B148','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B149','Jugo de manzana (grande)',43,'',32,'imagenes/B149.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B149','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B150','Jugo de zanahoria (chico)',34,'',31,'imagenes/B150.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B150','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B151','Jugo de zanahoria (grande)',46,'',32,'imagenes/B151.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B151','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B152','Ensalada de pollo (chico)',25,'',33,'imagenes/B152.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B152','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B153','Ensalada de pollo (grande)',37,'',34,'imagenes/B153.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B153','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B154','Ensalada de atún (chico)',28,'',33,'imagenes/B154.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B154','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B155','Ensalada de atún (grande)',40,'',34,'imagenes/B155.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B155','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B156','Ensalada de frutas (chico)',31,'',33,'imagenes/B156.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B156','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B157','Ensalada de frutas (grande)',43,'',34,'imagenes/B157.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B157','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B158','Ensalada de verduras (chico)',34,'',33,'imagenes/B158.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B158','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B159','Ensalada de verduras (grande)',46,'',34,'imagenes/B159.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B159','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B160','Tostada de pollo (chico)',25,'',35,'imagenes/B160.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B160','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B161','Tostada de pollo (grande)',37,'',36,'imagenes/B161.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B161','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B162','Tostada de frijol (chico)',28,'',35,'imagenes/B162.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B162','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B163','Tostada de frijol (grande)',40,'',36,'imagenes/B163.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B163','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B164','Tostada de queso (chico)',31,'',35,'imagenes/B164.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B164','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B165','Tostada de queso (grande)',43,'',36,'imagenes/B165.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B165','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B166','Tostada de aguacate (chico)',34,'',35,'imagenes/B166.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B166','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B167','Tostada de aguacate (grande)',46,'',36,'imagenes/B167.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B167','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B168','Postre de vainilla (chico)',25,'',37,'imagenes/B168.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B168','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B169','Postre de vainilla (grande)',37,'',38,'imagenes/B169.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B169','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B170','Postre de limón (chico)',28,'',37,'imagenes/B170.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B170','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B171','Postre de limón (grande)',40,'',38,'imagenes/B171.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B171','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B172','Postre de coco (chico)',31,'',37,'imagenes/B172.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B172','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B173','Postre de coco (grande)',43,'',38,'imagenes/B173.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B173','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B174','Postre de chocolate (chico)',34,'',37,'imagenes/B174.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B174','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('B175','Postre de chocolate (grande)',46,'',38,'imagenes/B175.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('B175','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C001','Combo 1',70,'',40,'imagenes/C001.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C001','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C002','Combo 2',75,'',39,'imagenes/C002.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C002','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C003','Combo 3',80,'',40,'imagenes/C003.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C003','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C004','Combo 4',85,'',39,'imagenes/C004.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C004','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C005','Combo 5',90,'',40,'imagenes/C005.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C005','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C006','Combo 6',95,'',39,'imagenes/C006.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C006','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C007','Combo 7',100,'',40,'imagenes/C007.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C007','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C008','Combo 8',105,'',39,'imagenes/C008.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C008','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C009','Combo 9',110,'',40,'imagenes/C009.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C009','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C010','Combo 10',115,'',39,'imagenes/C010.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C010','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C011','Combo 11',120,'',40,'imagenes/C011.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C011','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C012','Combo 12',125,'',39,'imagenes/C012.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C012','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C013','Combo 13',130,'',40,'imagenes/C013.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C013','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C014','Combo 14',135,'',39,'imagenes/C014.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C014','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C015','Combo 15',65,'',40,'imagenes/C015.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C015','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C016','Combo 16',70,'',39,'imagenes/C016.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C016','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C017','Combo 17',75,'',40,'imagenes/C017.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C017','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C018','Combo 18',80,'',39,'imagenes/C018.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C018','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C019','Combo 19',85,'',40,'imagenes/C019.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C019','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C020','Combo 20',90,'',39,'imagenes/C020.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C020','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C021','Combo 21',95,'',40,'imagenes/C021.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C021','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C022','Combo 22',100,'',39,'imagenes/C022.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C022','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C023','Combo 23',105,'',40,'imagenes/C023.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C023','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C024','Combo 24',110,'',39,'imagenes/C024.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C024','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C025','Combo 25',115,'',40,'imagenes/C025.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C025','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C026','Combo 26',120,'',39,'imagenes/C026.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C026','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C027','Combo 27',125,'',40,'imagenes/C027.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C027','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C028','Combo 28',130,'',39,'imagenes/C028.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C028','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C029','Combo 29',135,'',40,'imagenes/C029.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C029','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C030','Combo 30',65,'',39,'imagenes/C030.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C030','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C031','Combo 31',70,'',40,'imagenes/C031.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C031','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C032','Combo 32',75,'',39,'imagenes/C032.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C032','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C033','Combo 33',80,'',40,'imagenes/C033.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C033','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C034','Combo 34',85,'',39,'imagenes/C034.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C034','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C035','Combo 35',90,'',40,'imagenes/C035.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C035','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C036','Combo 36',95,'',39,'imagenes/C036.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C036','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C037','Combo 37',100,'',40,'imagenes/C037.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C037','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C038','Combo 38',105,'',39,'imagenes/C038.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C038','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C039','Combo 39',110,'',40,'imagenes/C039.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C039','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C040','Combo 40',115,'',39,'imagenes/C040.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C040','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C041','Combo 41',120,'',40,'imagenes/C041.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C041','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C042','Combo 42',125,'',39,'imagenes/C042.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C042','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C043','Combo 43',130,'',40,'imagenes/C043.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C043','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C044','Combo 44',135,'',39,'imagenes/C044.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C044','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C045','Combo 45',65,'',40,'imagenes/C045.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C045','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C046','Combo 46',70,'',39,'imagenes/C046.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C046','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C047','Combo 47',75,'',40,'imagenes/C047.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C047','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C048','Combo 48',80,'',39,'imagenes/C048.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C048','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C049','Combo 49',85,'',40,'imagenes/C049.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C049','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C050','Combo 50',90,'',39,'imagenes/C050.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C050','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C051','Combo 51',95,'',40,'imagenes/C051.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C051','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C052','Combo 52',100,'',39,'imagenes/C052.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C052','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C053','Combo 53',105,'',40,'imagenes/C053.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C053','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C054','Combo 54',110,'',39,'imagenes/C054.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C054','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C055','Combo 55',115,'',40,'imagenes/C055.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C055','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C056','Combo 56',120,'',39,'imagenes/C056.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C056','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C057','Combo 57',125,'',40,'imagenes/C057.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C057','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C058','Combo 58',130,'',39,'imagenes/C058.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C058','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C059','Combo 59',135,'',40,'imagenes/C059.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C059','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C060','Combo 60',65,'',39,'imagenes/C060.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C060','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C061','Combo 61',70,'',40,'imagenes/C061.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C061','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C062','Combo 62',75,'',39,'imagenes/C062.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C062','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C063','Combo 63',80,'',40,'imagenes/C063.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C063','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C064','Combo 64',85,'',39,'imagenes/C064.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C064','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C065','Combo 65',90,'',40,'imagenes/C065.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C065','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C066','Combo 66',95,'',39,'imagenes/C066.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C066','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C067','Combo 67',100,'',40,'imagenes/C067.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C067','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C068','Combo 68',105,'',39,'imagenes/C068.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C068','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C069','Combo 69',110,'',40,'imagenes/C069.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C069','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C070','Combo 70',115,'',39,'imagenes/C070.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C070','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C071','Combo 71',120,'',40,'imagenes/C071.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C071','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C072','Combo 72',125,'',39,'imagenes/C072.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C072','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C073','Combo 73',130,'',40,'imagenes/C073.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C073','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C074','Combo 74',135,'',39,'imagenes/C074.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C074','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C075','Combo 75',65,'',40,'imagenes/C075.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C075','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C076','Combo 76',70,'',39,'imagenes/C076.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C076','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C077','Combo 77',75,'',40,'imagenes/C077.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C077','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C078','Combo 78',80,'',39,'imagenes/C078.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C078','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C079','Combo 79',85,'',40,'imagenes/C079.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C079','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C080','Combo 80',90,'',39,'imagenes/C080.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C080','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C081','Combo 81',95,'',40,'imagenes/C081.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C081','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C082','Combo 82',100,'',39,'imagenes/C082.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C082','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C083','Combo 83',105,'',40,'imagenes/C083.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C083','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C084','Combo 84',110,'',39,'imagenes/C084.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C084','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C085','Combo 85',115,'',40,'imagenes/C085.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C085','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C086','Combo 86',120,'',39,'imagenes/C086.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C086','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C087','Combo 87',125,'',40,'imagenes/C087.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C087','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C088','Combo 88',130,'',39,'imagenes/C088.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C088','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C089','Combo 89',135,'',40,'imagenes/C089.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C089','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C090','Combo 90',65,'',39,'imagenes/C090.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C090','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C091','Combo 91',70,'',40,'imagenes/C091.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C091','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C092','Combo 92',75,'',39,'imagenes/C092.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C092','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C093','Combo 93',80,'',40,'imagenes/C093.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C093','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C094','Combo 94',85,'',39,'imagenes/C094.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C094','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C095','Combo 95',90,'',40,'imagenes/C095.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C095','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C096','Combo 96',95,'',39,'imagenes/C096.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C096','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C097','Combo 97',100,'',40,'imagenes/C097.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C097','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C098','Combo 98',105,'',39,'imagenes/C098.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C098','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C099','Combo 99',110,'',40,'imagenes/C099.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C099','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C100','Combo 100',115,'',39,'imagenes/C100.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C100','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C101','Combo 101',120,'',40,'imagenes/C101.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C101','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C102','Combo 102',125,'',39,'imagenes/C102.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C102','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C103','Combo 103',130,'',40,'imagenes/C103.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C103','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C104','Combo 104',135,'',39,'imagenes/C104.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C104','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C105','Combo 105',65,'',40,'imagenes/C105.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C105','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C106','Combo 106',70,'',39,'imagenes/C106.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C106','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C107','Combo 107',75,'',40,'imagenes/C107.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C107','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C108','Combo 108',80,'',39,'imagenes/C108.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C108','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C109','Combo 109',85,'',40,'imagenes/C109.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C109','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C110','Combo 110',90,'',39,'imagenes/C110.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C110','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C111','Combo 111',95,'',40,'imagenes/C111.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C111','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C112','Combo 112',100,'',39,'imagenes/C112.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C112','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C113','Combo 113',105,'',40,'imagenes/C113.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C113','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C114','Combo 114',110,'',39,'imagenes/C114.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C114','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C115','Combo 115',115,'',40,'imagenes/C115.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C115','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C116','Combo 116',120,'',39,'imagenes/C116.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C116','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C117','Combo 117',125,'',40,'imagenes/C117.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C117','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C118','Combo 118',130,'',39,'imagenes/C118.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C118','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C119','Combo 119',135,'',40,'imagenes/C119.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C119','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C120','Combo 120',65,'',39,'imagenes/C120.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C120','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C121','Combo 121',70,'',40,'imagenes/C121.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C121','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C122','Combo 122',75,'',39,'imagenes/C122.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C122','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C123','Combo 123',80,'',40,'imagenes/C123.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C123','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C124','Combo 124',85,'',39,'imagenes/C124.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C124','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C125','Combo 125',90,'',40,'imagenes/C125.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C125','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C126','Combo 126',95,'',39,'imagenes/C126.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C126','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C127','Combo 127',100,'',40,'imagenes/C127.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C127','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C128','Combo 128',105,'',39,'imagenes/C128.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C128','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C129','Combo 129',110,'',40,'imagenes/C129.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C129','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C130','Combo 130',115,'',39,'imagenes/C130.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C130','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C131','Combo 131',120,'',40,'imagenes/C131.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C131','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C132','Combo 132',125,'',39,'imagenes/C132.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C132','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C133','Combo 133',130,'',40,'imagenes/C133.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C133','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C134','Combo 134',135,'',39,'imagenes/C134.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C134','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C135','Combo 135',65,'',40,'imagenes/C135.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C135','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C136','Combo 136',70,'',39,'imagenes/C136.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C136','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C137','Combo 137',75,'',40,'imagenes/C137.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C137','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C138','Combo 138',80,'',39,'imagenes/C138.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C138','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C139','Combo 139',85,'',40,'imagenes/C139.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C139','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C140','Combo 140',90,'',39,'imagenes/C140.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C140','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C141','Combo 141',95,'',40,'imagenes/C141.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C141','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C142','Combo 142',100,'',39,'imagenes/C142.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C142','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C143','Combo 143',105,'',40,'imagenes/C143.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C143','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C144','Combo 144',110,'',39,'imagenes/C144.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C144','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C145','Combo 145',115,'',40,'imagenes/C145.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C145','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C146','Combo 146',120,'',39,'imagenes/C146.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C146','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C147','Combo 147',125,'',40,'imagenes/C147.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C147','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C148','Combo 148',130,'',39,'imagenes/C148.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C148','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C149','Combo 149',135,'',40,'imagenes/C149.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C149','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C150','Combo 150',65,'',39,'imagenes/C150.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C150','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C151','Combo 151',70,'',40,'imagenes/C151.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C151','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C152','Combo 152',75,'',39,'imagenes/C152.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C152','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C153','Combo 153',80,'',40,'imagenes/C153.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C153','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C154','Combo 154',85,'',39,'imagenes/C154.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C154','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C155','Combo 155',90,'',40,'imagenes/C155.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C155','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C156','Combo 156',95,'',39,'imagenes/C156.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C156','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C157','Combo 157',100,'',40,'imagenes/C157.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C157','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C158','Combo 158',105,'',39,'imagenes/C158.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C158','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C159','Combo 159',110,'',40,'imagenes/C159.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C159','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C160','Combo 160',115,'',39,'imagenes/C160.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C160','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C161','Combo 161',120,'',40,'imagenes/C161.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C161','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C162','Combo 162',125,'',39,'imagenes/C162.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C162','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C163','Combo 163',130,'',40,'imagenes/C163.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C163','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C164','Combo 164',135,'',39,'imagenes/C164.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C164','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C165','Combo 165',65,'',40,'imagenes/C165.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C165','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C166','Combo 166',70,'',39,'imagenes/C166.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C166','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C167','Combo 167',75,'',40,'imagenes/C167.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C167','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C168','Combo 168',80,'',39,'imagenes/C168.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C168','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C169','Combo 169',85,'',40,'imagenes/C169.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C169','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C170','Combo 170',90,'',39,'imagenes/C170.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C170','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C171','Combo 171',95,'',40,'imagenes/C171.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C171','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C172','Combo 172',100,'',39,'imagenes/C172.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C172','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C173','Combo 173',105,'',40,'imagenes/C173.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C173','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C174','Combo 174',110,'',39,'imagenes/C174.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C174','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C175','Combo 175',115,'',40,'imagenes/C175.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C175','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C176','Combo 176',120,'',39,'imagenes/C176.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C176','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C177','Combo 177',125,'',40,'imagenes/C177.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C177','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C178','Combo 178',130,'',39,'imagenes/C178.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C178','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C179','Combo 179',135,'',40,'imagenes/C179.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C179','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C180','Combo 180',65,'',39,'imagenes/C180.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C180','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C181','Combo 181',70,'',40,'imagenes/C181.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C181','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C182','Combo 182',75,'',39,'imagenes/C182.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C182','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C183','Combo 183',80,'',40,'imagenes/C183.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C183','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C184','Combo 184',85,'',39,'imagenes/C184.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C184','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C185','Combo 185',90,'',40,'imagenes/C185.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C185','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C186','Combo 186',95,'',39,'imagenes/C186.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C186','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C187','Combo 187',100,'',40,'imagenes/C187.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C187','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C188','Combo 188',105,'',39,'imagenes/C188.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C188','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C189','Combo 189',110,'',40,'imagenes/C189.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C189','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C190','Combo 190',115,'',39,'imagenes/C190.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C190','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C191','Combo 191',120,'',40,'imagenes/C191.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C191','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C192','Combo 192',125,'',39,'imagenes/C192.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C192','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C193','Combo 193',130,'',40,'imagenes/C193.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C193','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C194','Combo 194',135,'',39,'imagenes/C194.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C194','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C195','Combo 195',65,'',40,'imagenes/C195.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C195','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C196','Combo 196',70,'',39,'imagenes/C196.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C196','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C197','Combo 197',75,'',40,'imagenes/C197.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C197','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C198','Combo 198',80,'',39,'imagenes/C198.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C198','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C199','Combo 199',85,'',40,'imagenes/C199.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C199','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C200','Combo 200',90,'',39,'imagenes/C200.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C200','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C201','Combo 201',95,'',40,'imagenes/C201.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C201','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C202','Combo 202',100,'',39,'imagenes/C202.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C202','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C203','Combo 203',105,'',40,'imagenes/C203.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C203','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C204','Combo 204',110,'',39,'imagenes/C204.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C204','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C205','Combo 205',115,'',40,'imagenes/C205.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C205','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C206','Combo 206',120,'',39,'imagenes/C206.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C206','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C207','Combo 207',125,'',40,'imagenes/C207.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C207','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C208','Combo 208',130,'',39,'imagenes/C208.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C208','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C209','Combo 209',135,'',40,'imagenes/C209.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C209','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C210','Combo 210',65,'',39,'imagenes/C210.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C210','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C211','Combo 211',70,'',40,'imagenes/C211.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C211','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C212','Combo 212',75,'',39,'imagenes/C212.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C212','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C213','Combo 213',80,'',40,'imagenes/C213.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C213','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C214','Combo 214',85,'',39,'imagenes/C214.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C214','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C215','Combo 215',90,'',40,'imagenes/C215.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C215','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C216','Combo 216',95,'',39,'imagenes/C216.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C216','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C217','Combo 217',100,'',40,'imagenes/C217.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C217','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C218','Combo 218',105,'',39,'imagenes/C218.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C218','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C219','Combo 219',110,'',40,'imagenes/C219.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C219','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C220','Combo 220',115,'',39,'imagenes/C220.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C220','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C221','Combo 221',120,'',40,'imagenes/C221.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C221','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C222','Combo 222',125,'',39,'imagenes/C222.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C222','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C223','Combo 223',130,'',40,'imagenes/C223.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C223','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C224','Combo 224',135,'',39,'imagenes/C224.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C224','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C225','Combo 225',65,'',40,'imagenes/C225.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C225','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C226','Combo 226',70,'',39,'imagenes/C226.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C226','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C227','Combo 227',75,'',40,'imagenes/C227.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C227','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C228','Combo 228',80,'',39,'imagenes/C228.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C228','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C229','Combo 229',85,'',40,'imagenes/C229.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C229','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C230','Combo 230',90,'',39,'imagenes/C230.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C230','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C231','Combo 231',95,'',40,'imagenes/C231.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C231','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C232','Combo 232',100,'',39,'imagenes/C232.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C232','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C233','Combo 233',105,'',40,'imagenes/C233.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C233','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C234','Combo 234',110,'',39,'imagenes/C234.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C234','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C235','Combo 235',115,'',40,'imagenes/C235.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C235','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C236','Combo 236',120,'',39,'imagenes/C236.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C236','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C237','Combo 237',125,'',40,'imagenes/C237.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C237','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C238','Combo 238',130,'',39,'imagenes/C238.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C238','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C239','Combo 239',135,'',40,'imagenes/C239.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C239','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C240','Combo 240',65,'',39,'imagenes/C240.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C240','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C241','Combo 241',70,'',40,'imagenes/C241.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C241','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C242','Combo 242',75,'',39,'imagenes/C242.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C242','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C243','Combo 243',80,'',40,'imagenes/C243.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C243','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C244','Combo 244',85,'',39,'imagenes/C244.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C244','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C245','Combo 245',90,'',40,'imagenes/C245.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C245','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C246','Combo 246',95,'',39,'imagenes/C246.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C246','Entrada inicial',20,CURRENT_TIMESTAMP);
GO
INSERT INTO Producto(codigo,nombre,precio,presentacion,subcategoria,imagen,existencia,minimo) VALUES('C247','Combo 247',100,'',40,'imagenes/C247.png',20,5);
GO
INSERT INTO Movimiento(codigo,tipo,cantidad,fecha) VALUES('C247','Entrada inicial',20,CURRENT_TIMESTAMP);
COMMIT;
