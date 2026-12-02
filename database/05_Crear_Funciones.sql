/*
    Proyecto: Nexo Andino Tecnologia
    Etapa 6: funciones reutilizables para calcular importes e inventario.
    Requisitos: tablas y datos de las etapas anteriores.
    CREATE OR ALTER requiere SQL Server 2016 SP1 o posterior.
*/

USE [NexoAndinoDB];
GO

CREATE OR ALTER FUNCTION dbo.fn_TotalVenta
(
    @VentaID INT
)
RETURNS DECIMAL(19,2)
AS
BEGIN
    DECLARE @Total DECIMAL(19,2);

    IF NOT EXISTS
    (
        SELECT 1
        FROM dbo.Venta
        WHERE VentaID = @VentaID
    )
    BEGIN
        RETURN NULL;
    END;

    SELECT @Total = COALESCE(SUM(dv.Cantidad * dv.PrecioUnitario), 0)
    FROM dbo.DetalleVenta AS dv
    WHERE dv.VentaID = @VentaID;

    RETURN @Total;
END;
GO

CREATE OR ALTER FUNCTION dbo.fn_StockPorProducto
(
    @ProductoID INT
)
RETURNS TABLE
AS
RETURN
(
    SELECT
        p.ProductoID,
        COALESCE
        (
            (
                SELECT SUM(dc.Cantidad)
                FROM dbo.DetalleCompra AS dc
                INNER JOIN dbo.Compra AS c
                    ON c.CompraID = dc.CompraID
                WHERE dc.ProductoID = p.ProductoID
                  AND c.Estado = 'Recibida'
            ),
            0
        )
        -
        COALESCE
        (
            (
                SELECT SUM(dv.Cantidad)
                FROM dbo.DetalleVenta AS dv
                INNER JOIN dbo.Venta AS v
                    ON v.VentaID = dv.VentaID
                WHERE dv.ProductoID = p.ProductoID
                  AND v.Estado = 'Completada'
            ),
            0
        ) AS StockActual,
        p.StockMinimo
    FROM dbo.Producto AS p
    WHERE p.ProductoID = @ProductoID
);
GO
