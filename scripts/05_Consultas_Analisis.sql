/*
    Proyecto: Nexo Andino Tecnologia
    Etapa 5: consultas de practica y analisis empresarial.
    Requisito: ejecutar despues de database\04_Insertar_Datos.sql.
    Cada bloque SELECT puede ejecutarse por separado en SSMS.
*/

USE [NexoAndinoDB];
GO

SET NOCOUNT ON;
GO

-- 01. SELECT basico: catalogo de productos.
SELECT ProductoID, SKU, Nombre, PrecioVenta
FROM dbo.Producto;
GO

-- 02. WHERE: empleados con salario mayor que S/ 2500.
SELECT EmpleadoID, Nombres, Apellidos, Puesto, Salario
FROM dbo.Empleado
WHERE Salario > 2500
ORDER BY Salario DESC;
GO

-- 03. ORDER BY: productos del mas caro al mas economico.
SELECT SKU, Nombre, PrecioVenta
FROM dbo.Producto
ORDER BY PrecioVenta DESC, Nombre ASC;
GO

-- 04. DISTINCT: categorias presentes en el catalogo.
SELECT DISTINCT c.Nombre AS Categoria
FROM dbo.Categoria AS c
INNER JOIN dbo.Producto AS p
    ON p.CategoriaID = c.CategoriaID
ORDER BY c.Nombre;
GO

-- 05. BETWEEN: ventas completadas durante el primer trimestre de 2025.
SELECT VentaID, FechaVenta, ClienteID, EmpleadoID, Estado
FROM dbo.Venta
WHERE Estado = 'Completada'
  AND FechaVenta BETWEEN '2025-01-01T00:00:00' AND '2025-03-31T23:59:59'
ORDER BY FechaVenta;
GO

-- 06. LIKE: productos cuyo nombre contiene la palabra "Laptop".
SELECT SKU, Nombre, PrecioVenta
FROM dbo.Producto
WHERE Nombre LIKE N'%Laptop%';
GO

-- 07. IN: productos pertenecientes a Computadoras o Redes.
SELECT p.SKU, p.Nombre, c.Nombre AS Categoria, p.PrecioVenta
FROM dbo.Producto AS p
INNER JOIN dbo.Categoria AS c
    ON c.CategoriaID = p.CategoriaID
WHERE c.Nombre IN (N'Computadoras', N'Redes')
ORDER BY c.Nombre, p.Nombre;
GO

-- 08. COUNT: cantidad de clientes registrados.
SELECT COUNT(*) AS TotalClientes
FROM dbo.Cliente;
GO

-- 09. SUM: ingresos de ventas completadas.
SELECT CAST(SUM(dv.Cantidad * dv.PrecioUnitario) AS DECIMAL(12,2)) AS IngresosTotales
FROM dbo.Venta AS v
INNER JOIN dbo.DetalleVenta AS dv
    ON dv.VentaID = v.VentaID
WHERE v.Estado = 'Completada';
GO

-- 10. AVG: salario promedio de los empleados.
SELECT CAST(AVG(Salario) AS DECIMAL(10,2)) AS SalarioPromedio
FROM dbo.Empleado;
GO

-- 11. MAX y MIN: salarios maximo y minimo.
SELECT MAX(Salario) AS SalarioMaximo,
       MIN(Salario) AS SalarioMinimo
FROM dbo.Empleado;
GO

-- 12. Subconsulta: empleado o empleados con el salario mas alto.
SELECT EmpleadoID, Nombres, Apellidos, Puesto, Salario
FROM dbo.Empleado
WHERE Salario = (SELECT MAX(Salario) FROM dbo.Empleado);
GO

-- 13. GROUP BY y LEFT JOIN: numero de ventas e ingresos por empleado.
SELECT
    e.EmpleadoID,
    CONCAT(e.Nombres, N' ', e.Apellidos) AS Empleado,
    COUNT(DISTINCT v.VentaID) AS VentasCompletadas,
    CAST(COALESCE(SUM(dv.Cantidad * dv.PrecioUnitario), 0) AS DECIMAL(12,2)) AS Ingresos
FROM dbo.Empleado AS e
LEFT JOIN dbo.Venta AS v
    ON v.EmpleadoID = e.EmpleadoID
   AND v.Estado = 'Completada'
LEFT JOIN dbo.DetalleVenta AS dv
    ON dv.VentaID = v.VentaID
GROUP BY e.EmpleadoID, e.Nombres, e.Apellidos
ORDER BY Ingresos DESC, Empleado;
GO

-- 14. HAVING: clientes con mas de una venta completada.
SELECT
    c.ClienteID,
    c.NombreRazonSocial,
    COUNT(v.VentaID) AS CantidadVentas
FROM dbo.Cliente AS c
INNER JOIN dbo.Venta AS v
    ON v.ClienteID = c.ClienteID
WHERE v.Estado = 'Completada'
GROUP BY c.ClienteID, c.NombreRazonSocial
HAVING COUNT(v.VentaID) > 1
ORDER BY CantidadVentas DESC, c.NombreRazonSocial;
GO

-- 15. INNER JOIN de varias tablas: detalle de ventas completadas.
SELECT
    v.VentaID,
    v.FechaVenta,
    c.NombreRazonSocial AS Cliente,
    CONCAT(e.Nombres, N' ', e.Apellidos) AS Empleado,
    p.SKU,
    p.Nombre AS Producto,
    dv.Cantidad,
    dv.PrecioUnitario,
    CAST(dv.Cantidad * dv.PrecioUnitario AS DECIMAL(12,2)) AS Subtotal
FROM dbo.Venta AS v
INNER JOIN dbo.Cliente AS c
    ON c.ClienteID = v.ClienteID
INNER JOIN dbo.Empleado AS e
    ON e.EmpleadoID = v.EmpleadoID
INNER JOIN dbo.DetalleVenta AS dv
    ON dv.VentaID = v.VentaID
INNER JOIN dbo.Producto AS p
    ON p.ProductoID = dv.ProductoID
WHERE v.Estado = 'Completada'
ORDER BY v.FechaVenta, v.VentaID, dv.NumeroLinea;
GO

-- 16. LEFT JOIN: clientes y cantidad de ventas completadas en enero de 2025.
-- Las fechas de enero se filtran en ON para conservar clientes con cero ventas en ese mes.
SELECT
    c.ClienteID,
    c.NombreRazonSocial,
    COUNT(v.VentaID) AS VentasEnero
FROM dbo.Cliente AS c
LEFT JOIN dbo.Venta AS v
    ON v.ClienteID = c.ClienteID
   AND v.Estado = 'Completada'
   AND v.FechaVenta >= '2025-01-01'
   AND v.FechaVenta < '2025-02-01'
GROUP BY c.ClienteID, c.NombreRazonSocial
ORDER BY c.NombreRazonSocial;
GO

-- 17. RIGHT JOIN: todos los productos y sus lineas de venta de enero (si existen).
SELECT
    p.SKU,
    p.Nombre AS Producto,
    enero.VentaID,
    enero.Cantidad
FROM
(
    SELECT dv.ProductoID, dv.VentaID, dv.Cantidad
    FROM dbo.DetalleVenta AS dv
    INNER JOIN dbo.Venta AS v
        ON v.VentaID = dv.VentaID
    WHERE v.Estado = 'Completada'
      AND v.FechaVenta >= '2025-01-01'
      AND v.FechaVenta < '2025-02-01'
) AS enero
RIGHT JOIN dbo.Producto AS p
    ON p.ProductoID = enero.ProductoID
ORDER BY p.Nombre, enero.VentaID;
GO

-- 18. Subconsulta: productos con precio superior al promedio del catalogo.
SELECT SKU, Nombre, PrecioVenta
FROM dbo.Producto
WHERE PrecioVenta > (SELECT AVG(PrecioVenta) FROM dbo.Producto)
ORDER BY PrecioVenta DESC;
GO

-- 19. Condiciones multiples: ventas a clientes empresa entre abril y junio de 2025.
SELECT
    v.VentaID,
    v.FechaVenta,
    c.NombreRazonSocial AS Cliente,
    v.EmpleadoID
FROM dbo.Venta AS v
INNER JOIN dbo.Cliente AS c
    ON c.ClienteID = v.ClienteID
WHERE v.Estado = 'Completada'
  AND v.FechaVenta >= '2025-04-01'
  AND v.FechaVenta < '2025-07-01'
  AND c.TipoCliente = 'E'
ORDER BY v.FechaVenta;
GO

-- 20. Fechas y GROUP BY: ingresos de ventas completadas por mes.
SELECT
    YEAR(v.FechaVenta) AS Anio,
    MONTH(v.FechaVenta) AS Mes,
    COUNT(DISTINCT v.VentaID) AS CantidadVentas,
    CAST(SUM(dv.Cantidad * dv.PrecioUnitario) AS DECIMAL(12,2)) AS Ingresos
FROM dbo.Venta AS v
INNER JOIN dbo.DetalleVenta AS dv
    ON dv.VentaID = v.VentaID
WHERE v.Estado = 'Completada'
  AND v.FechaVenta >= '2025-01-01'
  AND v.FechaVenta < '2026-01-01'
GROUP BY YEAR(v.FechaVenta), MONTH(v.FechaVenta)
ORDER BY Anio, Mes;
GO

-- 21. Stock calculado: compras recibidas menos ventas completadas.
WITH ComprasRecibidas AS
(
    SELECT dc.ProductoID, SUM(dc.Cantidad) AS CantidadRecibida
    FROM dbo.DetalleCompra AS dc
    INNER JOIN dbo.Compra AS c
        ON c.CompraID = dc.CompraID
    WHERE c.Estado = 'Recibida'
    GROUP BY dc.ProductoID
),
VentasCompletadas AS
(
    SELECT dv.ProductoID, SUM(dv.Cantidad) AS CantidadVendida
    FROM dbo.DetalleVenta AS dv
    INNER JOIN dbo.Venta AS v
        ON v.VentaID = dv.VentaID
    WHERE v.Estado = 'Completada'
    GROUP BY dv.ProductoID
)
SELECT
    p.SKU,
    p.Nombre,
    COALESCE(cr.CantidadRecibida, 0) - COALESCE(vc.CantidadVendida, 0) AS StockCalculado,
    p.StockMinimo
FROM dbo.Producto AS p
LEFT JOIN ComprasRecibidas AS cr
    ON cr.ProductoID = p.ProductoID
LEFT JOIN VentasCompletadas AS vc
    ON vc.ProductoID = p.ProductoID
WHERE COALESCE(cr.CantidadRecibida, 0) - COALESCE(vc.CantidadVendida, 0) <= p.StockMinimo
ORDER BY p.SKU;
GO

-- 22. Productos mas vendidos por unidades, limitado a los cinco primeros.
SELECT TOP (5)
    p.SKU,
    p.Nombre,
    SUM(dv.Cantidad) AS UnidadesVendidas
FROM dbo.Producto AS p
INNER JOIN dbo.DetalleVenta AS dv
    ON dv.ProductoID = p.ProductoID
INNER JOIN dbo.Venta AS v
    ON v.VentaID = dv.VentaID
WHERE v.Estado = 'Completada'
GROUP BY p.SKU, p.Nombre
ORDER BY UnidadesVendidas DESC, p.Nombre;
GO

-- 23. Clientes con mayor importe comprado, considerando ventas completadas.
SELECT TOP (5)
    c.ClienteID,
    c.NombreRazonSocial,
    COUNT(DISTINCT v.VentaID) AS CantidadVentas,
    CAST(SUM(dv.Cantidad * dv.PrecioUnitario) AS DECIMAL(12,2)) AS ImporteTotal
FROM dbo.Cliente AS c
INNER JOIN dbo.Venta AS v
    ON v.ClienteID = c.ClienteID
INNER JOIN dbo.DetalleVenta AS dv
    ON dv.VentaID = v.VentaID
WHERE v.Estado = 'Completada'
GROUP BY c.ClienteID, c.NombreRazonSocial
ORDER BY ImporteTotal DESC, c.NombreRazonSocial;
GO

-- 24. Consultas de compra: proveedor, empleado, producto y costo de cada linea.
SELECT TOP (15)
    c.NumeroDocumentoProveedor,
    c.FechaCompra,
    c.Estado,
    pr.RazonSocial AS Proveedor,
    CONCAT(e.Nombres, N' ', e.Apellidos) AS Empleado,
    p.SKU,
    p.Nombre AS Producto,
    dc.Cantidad,
    dc.CostoUnitario
FROM dbo.Compra AS c
INNER JOIN dbo.Proveedor AS pr
    ON pr.ProveedorID = c.ProveedorID
INNER JOIN dbo.Empleado AS e
    ON e.EmpleadoID = c.EmpleadoID
INNER JOIN dbo.DetalleCompra AS dc
    ON dc.CompraID = c.CompraID
INNER JOIN dbo.Producto AS p
    ON p.ProductoID = dc.ProductoID
ORDER BY c.FechaCompra DESC, c.NumeroDocumentoProveedor, dc.NumeroLinea;
GO

-- 25. COUNT y GROUP BY: cantidad de documentos de venta por estado.
SELECT Estado, COUNT(*) AS CantidadVentas
FROM dbo.Venta
GROUP BY Estado
ORDER BY Estado;
GO
