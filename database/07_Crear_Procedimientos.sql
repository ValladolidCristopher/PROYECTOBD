/*
    Proyecto: Nexo Andino Tecnologia
    Etapa 6: procedimientos de consulta y reportes.
    Requisitos: ejecutar despues de 05_Crear_Funciones.sql y 06_Crear_Vistas.sql.
*/

USE [NexoAndinoDB];
GO

CREATE OR ALTER PROCEDURE dbo.usp_ConsultarVentasPorPeriodo
    @FechaInicio DATE,
    @FechaFin DATE
AS
BEGIN
    SET NOCOUNT ON;

    IF @FechaInicio IS NULL OR @FechaFin IS NULL
    BEGIN
        ;THROW 51020, N'Las fechas de inicio y fin son obligatorias.', 1;
    END;

    IF @FechaInicio > @FechaFin
    BEGIN
        ;THROW 51021, N'La fecha de inicio no puede ser posterior a la fecha de fin.', 1;
    END;

    SELECT
        VentaID,
        FechaVenta,
        ClienteID,
        Cliente,
        EmpleadoID,
        Empleado,
        TotalVenta
    FROM dbo.vw_VentasCompletadas
    WHERE FechaVenta >= @FechaInicio
      AND FechaVenta < DATEADD(DAY, 1, @FechaFin)
    ORDER BY FechaVenta, VentaID;
END;
GO

CREATE OR ALTER PROCEDURE dbo.usp_ProductosConBajoStock
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        ProductoID,
        SKU,
        Producto,
        Categoria,
        StockActual,
        StockMinimo
    FROM dbo.vw_StockProductos
    WHERE BajoStock = 1
    ORDER BY SKU;
END;
GO

CREATE OR ALTER PROCEDURE dbo.usp_ResumenVentasPorEmpleado
    @FechaInicio DATE,
    @FechaFin DATE
AS
BEGIN
    SET NOCOUNT ON;

    IF @FechaInicio IS NULL OR @FechaFin IS NULL
    BEGIN
        ;THROW 51022, N'Las fechas de inicio y fin son obligatorias.', 1;
    END;

    IF @FechaInicio > @FechaFin
    BEGIN
        ;THROW 51023, N'La fecha de inicio no puede ser posterior a la fecha de fin.', 1;
    END;

    SELECT
        EmpleadoID,
        Empleado,
        COUNT(*) AS CantidadVentas,
        CAST(SUM(TotalVenta) AS DECIMAL(19,2)) AS Ingresos
    FROM dbo.vw_VentasCompletadas
    WHERE FechaVenta >= @FechaInicio
      AND FechaVenta < DATEADD(DAY, 1, @FechaFin)
    GROUP BY EmpleadoID, Empleado
    ORDER BY Ingresos DESC, Empleado;
END;
GO
