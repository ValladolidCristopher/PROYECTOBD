/*
    Proyecto: Nexo Andino Tecnologia
    Etapa 9: pruebas automatizadas no destructivas.
    Requisitos: base, datos, funciones, vistas y procedimientos creados.
    Las pruebas de CHECK, UNIQUE y FOREIGN KEY usan transacciones con ROLLBACK.
*/

IF DB_ID(N'NexoAndinoDB') IS NULL
BEGIN
    THROW 51100, N'No existe la base NexoAndinoDB. Ejecuta primero las etapas 1 a 6.', 1;
END;
GO

USE [NexoAndinoDB];
GO

SET NOCOUNT ON;
SET XACT_ABORT OFF;

PRINT 'Prueba 1: estructura y objetos.';

IF (SELECT COUNT(*) FROM sys.tables WHERE schema_id = SCHEMA_ID(N'dbo')) <> 9
    THROW 51101, N'Fallo: se esperaban 9 tablas dbo.', 1;

IF
(
    SELECT COUNT(*)
    FROM sys.key_constraints
    WHERE type = 'PK'
      AND parent_object_id IN
      (
          SELECT object_id
          FROM sys.tables
          WHERE schema_id = SCHEMA_ID(N'dbo')
      )
) <> 9
    THROW 51102, N'Fallo: se esperaban 9 claves primarias.', 1;

IF (SELECT COUNT(*) FROM sys.foreign_keys WHERE is_disabled = 0 AND is_not_trusted = 0) <> 9
    THROW 51103, N'Fallo: se esperaban 9 claves foraneas habilitadas y confiables.', 1;

IF
(
    SELECT COUNT(*)
    FROM sys.check_constraints
    WHERE parent_object_id IN
    (
        SELECT object_id
        FROM sys.tables
        WHERE schema_id = SCHEMA_ID(N'dbo')
    )
) <> 14
    THROW 51104, N'Fallo: se esperaban 14 restricciones CHECK.', 1;

IF
(
    SELECT COUNT(*)
    FROM sys.default_constraints
    WHERE parent_object_id IN
    (
        SELECT object_id
        FROM sys.tables
        WHERE schema_id = SCHEMA_ID(N'dbo')
    )
) <> 10
    THROW 51105, N'Fallo: se esperaban 10 restricciones DEFAULT.', 1;

IF (SELECT COUNT(*) FROM sys.views WHERE schema_id = SCHEMA_ID(N'dbo')) <> 3
    THROW 51106, N'Fallo: se esperaban 3 vistas.', 1;

IF
(
    SELECT COUNT(*)
    FROM sys.objects
    WHERE schema_id = SCHEMA_ID(N'dbo')
      AND type IN ('FN', 'IF')
) <> 2
    THROW 51107, N'Fallo: se esperaban 2 funciones de usuario.', 1;

IF
(
    SELECT COUNT(*)
    FROM sys.procedures
    WHERE schema_id = SCHEMA_ID(N'dbo')
) <> 3
    THROW 51108, N'Fallo: se esperaban 3 procedimientos almacenados.', 1;

PRINT 'OK: tablas, claves, restricciones, vistas, funciones y procedimientos.';

PRINT 'Prueba 2: datos de prueba insertados.';

IF (SELECT COUNT(*) FROM dbo.Cliente) <> 8
    THROW 51110, N'Fallo: se esperaban 8 clientes.', 1;
IF (SELECT COUNT(*) FROM dbo.Empleado) <> 5
    THROW 51111, N'Fallo: se esperaban 5 empleados.', 1;
IF (SELECT COUNT(*) FROM dbo.Proveedor) <> 5
    THROW 51112, N'Fallo: se esperaban 5 proveedores.', 1;
IF (SELECT COUNT(*) FROM dbo.Categoria) <> 5
    THROW 51113, N'Fallo: se esperaban 5 categorias.', 1;
IF (SELECT COUNT(*) FROM dbo.Producto) <> 10
    THROW 51114, N'Fallo: se esperaban 10 productos.', 1;
IF (SELECT COUNT(*) FROM dbo.Compra) <> 7
    THROW 51115, N'Fallo: se esperaban 7 compras.', 1;
IF (SELECT COUNT(*) FROM dbo.DetalleCompra) <> 21
    THROW 51116, N'Fallo: se esperaban 21 detalles de compra.', 1;
IF (SELECT COUNT(*) FROM dbo.Venta) <> 13
    THROW 51117, N'Fallo: se esperaban 13 ventas.', 1;
IF (SELECT COUNT(*) FROM dbo.DetalleVenta) <> 34
    THROW 51118, N'Fallo: se esperaban 34 detalles de venta.', 1;

PRINT 'OK: cantidades de registros coinciden con la carga de prueba.';

PRINT 'Prueba 3: integridad referencial de filas existentes.';

DECLARE @FilasHuerfanas INT;
SELECT @FilasHuerfanas =
      (SELECT COUNT(*) FROM dbo.Producto AS p
       WHERE NOT EXISTS (SELECT 1 FROM dbo.Categoria AS c WHERE c.CategoriaID = p.CategoriaID))
    + (SELECT COUNT(*) FROM dbo.Compra AS c
       WHERE NOT EXISTS (SELECT 1 FROM dbo.Proveedor AS p WHERE p.ProveedorID = c.ProveedorID))
    + (SELECT COUNT(*) FROM dbo.Compra AS c
       WHERE NOT EXISTS (SELECT 1 FROM dbo.Empleado AS e WHERE e.EmpleadoID = c.EmpleadoID))
    + (SELECT COUNT(*) FROM dbo.DetalleCompra AS d
       WHERE NOT EXISTS (SELECT 1 FROM dbo.Compra AS c WHERE c.CompraID = d.CompraID))
    + (SELECT COUNT(*) FROM dbo.DetalleCompra AS d
       WHERE NOT EXISTS (SELECT 1 FROM dbo.Producto AS p WHERE p.ProductoID = d.ProductoID))
    + (SELECT COUNT(*) FROM dbo.Venta AS v
       WHERE NOT EXISTS (SELECT 1 FROM dbo.Cliente AS c WHERE c.ClienteID = v.ClienteID))
    + (SELECT COUNT(*) FROM dbo.Venta AS v
       WHERE NOT EXISTS (SELECT 1 FROM dbo.Empleado AS e WHERE e.EmpleadoID = v.EmpleadoID))
    + (SELECT COUNT(*) FROM dbo.DetalleVenta AS d
       WHERE NOT EXISTS (SELECT 1 FROM dbo.Venta AS v WHERE v.VentaID = d.VentaID))
    + (SELECT COUNT(*) FROM dbo.DetalleVenta AS d
       WHERE NOT EXISTS (SELECT 1 FROM dbo.Producto AS p WHERE p.ProductoID = d.ProductoID));

IF @FilasHuerfanas <> 0
    THROW 51120, N'Fallo: se encontraron filas sin registro padre.', 1;

PRINT 'OK: no hay filas huerfanas en las relaciones.';

PRINT 'Prueba 4: CHECK, UNIQUE y FOREIGN KEY rechazan valores invalidos.';

DECLARE @CheckRechazado BIT = 0;
BEGIN TRY
    BEGIN TRANSACTION;
    UPDATE dbo.Cliente
    SET TipoCliente = 'X'
    WHERE ClienteID = (SELECT MIN(ClienteID) FROM dbo.Cliente);
    ROLLBACK TRANSACTION;
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    IF ERROR_NUMBER() = 547
        SET @CheckRechazado = 1;
    ELSE
        THROW;
END CATCH;

IF @CheckRechazado = 0
    THROW 51121, N'Fallo: el CHECK de TipoCliente no rechazo el valor invalido.', 1;

DECLARE @UniqueRechazado BIT = 0;
BEGIN TRY
    BEGIN TRANSACTION;
    DECLARE @SKUExistente VARCHAR(30);
    DECLARE @ProductoParaDuplicar INT;

    SELECT @SKUExistente = SKU
    FROM dbo.Producto
    WHERE ProductoID = (SELECT MIN(ProductoID) FROM dbo.Producto);

    SELECT @ProductoParaDuplicar = MAX(ProductoID)
    FROM dbo.Producto;

    UPDATE dbo.Producto
    SET SKU = @SKUExistente
    WHERE ProductoID = @ProductoParaDuplicar;
    ROLLBACK TRANSACTION;
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    IF ERROR_NUMBER() IN (2601, 2627)
        SET @UniqueRechazado = 1;
    ELSE
        THROW;
END CATCH;

IF @UniqueRechazado = 0
    THROW 51122, N'Fallo: UNIQUE de SKU no rechazo un duplicado.', 1;

DECLARE @ForeignKeyRechazada BIT = 0;
BEGIN TRY
    BEGIN TRANSACTION;
    UPDATE dbo.Producto
    SET CategoriaID = -999999
    WHERE ProductoID = (SELECT MIN(ProductoID) FROM dbo.Producto);
    ROLLBACK TRANSACTION;
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    IF ERROR_NUMBER() = 547
        SET @ForeignKeyRechazada = 1;
    ELSE
        THROW;
END CATCH;

IF @ForeignKeyRechazada = 0
    THROW 51123, N'Fallo: la FK de Producto no rechazo una categoria inexistente.', 1;

PRINT 'OK: CHECK, UNIQUE y FOREIGN KEY rechazaron los datos de prueba invalida.';

PRINT 'Prueba 5: totales e inventario de analisis.';

DECLARE @Ingresos DECIMAL(19,2);
SELECT @Ingresos = SUM(dv.Cantidad * dv.PrecioUnitario)
FROM dbo.Venta AS v
INNER JOIN dbo.DetalleVenta AS dv
    ON dv.VentaID = v.VentaID
WHERE v.Estado = 'Completada';

IF @Ingresos <> 39575.00
    THROW 51130, N'Fallo: los ingresos de prueba no coinciden con S/ 39575.00.', 1;

IF (SELECT COUNT(*) FROM dbo.vw_VentasCompletadas) <> 12
    THROW 51131, N'Fallo: la vista deberia mostrar 12 ventas completadas.', 1;

IF (SELECT COUNT(*) FROM dbo.vw_StockProductos) <> 10
    THROW 51132, N'Fallo: la vista de inventario deberia mostrar 10 productos.', 1;

IF (SELECT COUNT(*) FROM dbo.vw_StockProductos WHERE BajoStock = 1) <> 3
    THROW 51133, N'Fallo: se esperaban 3 productos con bajo stock.', 1;

IF (SELECT COUNT(*) FROM dbo.vw_IngresosMensuales) <> 6
    THROW 51134, N'Fallo: se esperaban 6 meses con ingresos.', 1;

PRINT 'OK: total S/ 39575.00, 12 ventas, 10 productos y 3 productos con bajo stock.';

PRINT 'Prueba 6: procedimientos almacenados.';

DECLARE @VentasEnero TABLE
(
    VentaID INT,
    FechaVenta DATETIME2(0),
    ClienteID INT,
    Cliente NVARCHAR(120),
    EmpleadoID INT,
    Empleado NVARCHAR(161),
    TotalVenta DECIMAL(19,2)
);

INSERT INTO @VentasEnero
EXEC dbo.usp_ConsultarVentasPorPeriodo
    @FechaInicio = '2025-01-01',
    @FechaFin = '2025-01-31';

IF (SELECT COUNT(*) FROM @VentasEnero) <> 2
    THROW 51140, N'Fallo: el procedimiento de periodo deberia devolver 2 ventas de enero.', 1;

DECLARE @StockBajo TABLE
(
    ProductoID INT,
    SKU VARCHAR(30),
    Producto NVARCHAR(120),
    Categoria NVARCHAR(80),
    StockActual INT,
    StockMinimo INT
);

INSERT INTO @StockBajo
EXEC dbo.usp_ProductosConBajoStock;

IF (SELECT COUNT(*) FROM @StockBajo) <> 3
    THROW 51141, N'Fallo: el procedimiento de bajo stock deberia devolver 3 productos.', 1;

DECLARE @VentasPorEmpleado TABLE
(
    EmpleadoID INT,
    Empleado NVARCHAR(161),
    CantidadVentas INT,
    Ingresos DECIMAL(19,2)
);

INSERT INTO @VentasPorEmpleado
EXEC dbo.usp_ResumenVentasPorEmpleado
    @FechaInicio = '2025-01-01',
    @FechaFin = '2025-06-30';

IF (SELECT COUNT(*) FROM @VentasPorEmpleado) <> 5
    THROW 51142, N'Fallo: el resumen por empleado deberia devolver 5 filas.', 1;

DECLARE @RangoInvalidoRechazado BIT = 0;
BEGIN TRY
    EXEC dbo.usp_ConsultarVentasPorPeriodo
        @FechaInicio = '2025-06-30',
        @FechaFin = '2025-01-01';
END TRY
BEGIN CATCH
    IF ERROR_NUMBER() = 51021
        SET @RangoInvalidoRechazado = 1;
    ELSE
        THROW;
END CATCH;

IF @RangoInvalidoRechazado = 0
    THROW 51143, N'Fallo: el procedimiento no rechazo un rango de fechas invertido.', 1;

PRINT 'OK: los procedimientos devolvieron los resultados esperados y rechazaron fechas invertidas.';

SELECT N'Pruebas locales' AS Resultado, N'APROBADAS' AS Estado;
GO
