USE CoffeShopIntegrador;
GO
SELECT codigo, UPPER(nombre) AS nombreMayusculas, precio
FROM Producto
WHERE precio >= 30
ORDER BY codigo;

SELECT COUNT(*) AS ventasDelDia
FROM Venta
WHERE fecha >= '2026-10-02' AND fecha < '2026-10-03';

SELECT SUM(d.cantidad * d.precioUnitario) AS totalVendido
FROM Venta v JOIN DetalleVenta d ON v.folio = d.folio
WHERE v.fecha >= '2026-10-02' AND v.fecha < '2026-10-03';

SELECT nombreVendido, cantidad, precioUnitario,
       cantidad * precioUnitario AS subtotal
FROM DetalleVenta
WHERE folio = 2
ORDER BY renglon;
