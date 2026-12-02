/*
    Proyecto: Nexo Andino Tecnologia
    Etapa 6: vistas de ventas, inventario e ingresos mensuales.
    Requisitos: ejecutar despues de 05_Crear_Funciones.sql.
*/

USE [NexoAndinoDB];
GO

CREATE OR ALTER VIEW dbo.vw_VentasCompletadas
AS
SELECT
    v.VentaID,
    v.FechaVenta,
    v.ClienteID,
    c.NombreRazonSocial AS Cliente,
    v.EmpleadoID,
    CONCAT(e.Nombres, N' ', e.Apellidos) AS Empleado,
    dbo.fn_TotalVenta(v.VentaID) AS TotalVenta
FROM dbo.Venta AS v
INNER JOIN dbo.Cliente AS c
    ON c.ClienteID = v.ClienteID
INNER JOIN dbo.Empleado AS e
    ON e.EmpleadoID = v.EmpleadoID
WHERE v.Estado = 'Completada';
GO

CREATE OR ALTER VIEW dbo.vw_StockProductos
AS
SELECT
    p.ProductoID,
    p.SKU,
    p.Nombre AS Producto,
    c.Nombre AS Categoria,
    p.PrecioVenta,
    inventario.StockActual,
    p.StockMinimo,
    CASE
        WHEN inventario.StockActual <= p.StockMinimo THEN CONVERT(BIT, 1)
        ELSE CONVERT(BIT, 0)
    END AS BajoStock
FROM dbo.Producto AS p
INNER JOIN dbo.Categoria AS c
    ON c.CategoriaID = p.CategoriaID
CROSS APPLY dbo.fn_StockPorProducto(p.ProductoID) AS inventario;
GO

CREATE OR ALTER VIEW dbo.vw_IngresosMensuales
AS
SELECT
    YEAR(v.FechaVenta) AS Anio,
    MONTH(v.FechaVenta) AS Mes,
    COUNT(DISTINCT v.VentaID) AS CantidadVentas,
    CAST(SUM(dv.Cantidad * dv.PrecioUnitario) AS DECIMAL(19,2)) AS Ingresos
FROM dbo.Venta AS v
INNER JOIN dbo.DetalleVenta AS dv
    ON dv.VentaID = v.VentaID
WHERE v.Estado = 'Completada'
GROUP BY YEAR(v.FechaVenta), MONTH(v.FechaVenta);
GO
