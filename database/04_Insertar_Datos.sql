/*
    Proyecto: Nexo Andino Tecnologia
    Script: insertar datos de prueba ficticios.
    Requisitos: ejecutar despues de 01, 02 y 03, con las tablas vacias.
    Ejecutar una sola vez. No contiene datos personales ni RUC reales.
*/

USE [NexoAndinoDB];
GO

SET NOCOUNT ON;
SET XACT_ABORT ON;

IF EXISTS (SELECT 1 FROM dbo.Cliente)
   OR EXISTS (SELECT 1 FROM dbo.Empleado)
   OR EXISTS (SELECT 1 FROM dbo.Proveedor)
   OR EXISTS (SELECT 1 FROM dbo.Categoria)
   OR EXISTS (SELECT 1 FROM dbo.Producto)
   OR EXISTS (SELECT 1 FROM dbo.Compra)
   OR EXISTS (SELECT 1 FROM dbo.DetalleCompra)
   OR EXISTS (SELECT 1 FROM dbo.Venta)
   OR EXISTS (SELECT 1 FROM dbo.DetalleVenta)
BEGIN
    ;THROW 51010, N'Las tablas no estan vacias. El script de datos de prueba se ejecuta una sola vez en una base vacia.', 1;
END;

BEGIN TRY
    BEGIN TRANSACTION;

    DECLARE @Clientes TABLE
    (
        NumeroDocumento VARCHAR(15) NOT NULL PRIMARY KEY,
        ClienteID INT NOT NULL
    );
    DECLARE @Empleados TABLE
    (
        NumeroDocumento VARCHAR(15) NOT NULL PRIMARY KEY,
        EmpleadoID INT NOT NULL
    );
    DECLARE @Proveedores TABLE
    (
        RUC VARCHAR(11) NOT NULL PRIMARY KEY,
        ProveedorID INT NOT NULL
    );
    DECLARE @Categorias TABLE
    (
        Nombre NVARCHAR(80) NOT NULL PRIMARY KEY,
        CategoriaID INT NOT NULL
    );
    DECLARE @Productos TABLE
    (
        SKU VARCHAR(30) NOT NULL PRIMARY KEY,
        ProductoID INT NOT NULL
    );

    INSERT dbo.Cliente
        (TipoCliente, NumeroDocumento, NombreRazonSocial, Email, Telefono, Direccion, FechaRegistro)
    OUTPUT INSERTED.NumeroDocumento, INSERTED.ClienteID
        INTO @Clientes (NumeroDocumento, ClienteID)
    VALUES
        ('P', 'DOC-P-0001', N'Ana Demo Cardenas', N'ana.demo@correo.test', '+51-TEST-0001', N'Av. Ejemplo 101, Lima', '2024-06-01'),
        ('P', 'DOC-P-0002', N'Luis Prueba Vega', N'luis.prueba@correo.test', '+51-TEST-0002', N'Jr. Ficticio 202, Lima', '2024-07-12'),
        ('P', 'DOC-P-0003', N'Sofia Ejemplo Ruiz', N'sofia.ejemplo@correo.test', '+51-TEST-0003', N'Calle Modelo 303, Lima', '2024-08-15'),
        ('P', 'DOC-P-0004', N'Diego Muestra Torres', N'diego.muestra@correo.test', '+51-TEST-0004', N'Av. Simulada 404, Lima', '2024-09-10'),
        ('P', 'DOC-P-0005', N'Elena Datos Paredes', N'elena.datos@correo.test', '+51-TEST-0005', N'Jr. Academico 505, Lima', '2024-10-05'),
        ('E', 'DOC-E-0001', N'Colegio Horizonte Ficticio', N'compras@horizonte.test', '+51-TEST-0011', N'Av. Educacion 110, Lima', '2024-05-20'),
        ('E', 'DOC-E-0002', N'Estudio Delta de Prueba', N'admin@delta.test', '+51-TEST-0012', N'Calle Proyecto 220, Lima', '2024-07-01'),
        ('E', 'DOC-E-0003', N'Taller Andino Demo', N'contacto@tallerandino.test', '+51-TEST-0013', N'Av. Innovacion 330, Lima', '2024-11-18');

    INSERT dbo.Empleado
        (NumeroDocumento, Nombres, Apellidos, Correo, Puesto, Salario, FechaContratacion)
    OUTPUT INSERTED.NumeroDocumento, INSERTED.EmpleadoID
        INTO @Empleados (NumeroDocumento, EmpleadoID)
    VALUES
        ('EMP-TEST-0001', N'Maria', N'Quiroz Demo', N'maria.quiroz@nexo.test', N'Asesora de ventas', 1800.00, '2021-03-15'),
        ('EMP-TEST-0002', N'Jorge', N'Salazar Prueba', N'jorge.salazar@nexo.test', N'Asesor de ventas', 2500.00, '2020-07-01'),
        ('EMP-TEST-0003', N'Lucia', N'Paredes Ejemplo', N'lucia.paredes@nexo.test', N'Analista comercial', 2850.00, '2022-01-10'),
        ('EMP-TEST-0004', N'Andres', N'Vega Muestra', N'andres.vega@nexo.test', N'Coordinador comercial', 3400.00, '2019-11-20'),
        ('EMP-TEST-0005', N'Carla', N'Mendoza Demo', N'carla.mendoza@nexo.test', N'Jefa de ventas', 4200.00, '2018-05-07');

    INSERT dbo.Proveedor
        (RUC, RazonSocial, Email, Telefono, Direccion)
    OUTPUT INSERTED.RUC, INSERTED.ProveedorID
        INTO @Proveedores (RUC, ProveedorID)
    VALUES
        ('20000000001', N'Tecno Mayorista Uno S.A.C.', N'ventas@mayoristauno.test', '+51-TEST-0101', N'Av. Industrial 100, Lima'),
        ('20000000002', N'Componentes del Pacifico S.A.C.', N'pedidos@componentespacifico.test', '+51-TEST-0102', N'Jr. Comercio 200, Lima'),
        ('20000000003', N'Redes y Sistemas Ficticios S.A.C.', N'contacto@redesficticias.test', '+51-TEST-0103', N'Calle Tecnologia 300, Lima'),
        ('20000000004', N'Oficina Digital de Prueba S.A.C.', N'ventas@oficinadigital.test', '+51-TEST-0104', N'Av. Central 400, Lima'),
        ('20000000005', N'Importadora Modelo S.A.C.', N'compras@importadoramodelo.test', '+51-TEST-0105', N'Jr. Almacen 500, Lima');

    INSERT dbo.Categoria (Nombre, Descripcion)
    OUTPUT INSERTED.Nombre, INSERTED.CategoriaID
        INTO @Categorias (Nombre, CategoriaID)
    VALUES
        (N'Computadoras', N'Equipos portatiles y de escritorio.'),
        (N'Perifericos', N'Monitores, teclados, mouse y camaras.'),
        (N'Almacenamiento', N'Unidades y medios de almacenamiento.'),
        (N'Redes', N'Equipos y accesorios de conectividad.'),
        (N'Impresion y oficina', N'Impresoras y mobiliario de oficina.');

    INSERT dbo.Producto
        (CategoriaID, SKU, Nombre, Descripcion, PrecioVenta, StockMinimo)
    OUTPUT INSERTED.SKU, INSERTED.ProductoID
        INTO @Productos (SKU, ProductoID)
    VALUES
        ((SELECT CategoriaID FROM @Categorias WHERE Nombre = N'Computadoras'), 'LAP-N14-001', N'Laptop Nube 14', N'Laptop ficticia de 14 pulgadas para oficina.', 4200.00, 3),
        ((SELECT CategoriaID FROM @Categorias WHERE Nombre = N'Perifericos'), 'MON-24-001', N'Monitor Vista 24', N'Monitor ficticio de 24 pulgadas.', 650.00, 4),
        ((SELECT CategoriaID FROM @Categorias WHERE Nombre = N'Perifericos'), 'TEC-MEC-001', N'Teclado Mecanico K1', N'Teclado mecanico de prueba.', 220.00, 5),
        ((SELECT CategoriaID FROM @Categorias WHERE Nombre = N'Perifericos'), 'MOU-OPT-001', N'Mouse Optico M2', N'Mouse optico para uso general.', 85.00, 8),
        ((SELECT CategoriaID FROM @Categorias WHERE Nombre = N'Almacenamiento'), 'SSD-1TB-001', N'SSD Rapido 1TB', N'Unidad de estado solido de 1 TB.', 390.00, 4),
        ((SELECT CategoriaID FROM @Categorias WHERE Nombre = N'Redes'), 'RTR-W6-001', N'Router Nexo WiFi 6', N'Router de prueba con conectividad WiFi 6.', 540.00, 3),
        ((SELECT CategoriaID FROM @Categorias WHERE Nombre = N'Impresion y oficina'), 'IMP-LAS-001', N'Impresora Laser P1', N'Impresora laser monocromatica.', 1050.00, 2),
        ((SELECT CategoriaID FROM @Categorias WHERE Nombre = N'Perifericos'), 'CAM-HD-001', N'Camara Web HD', N'Camara web ficticia para videollamadas.', 180.00, 6),
        ((SELECT CategoriaID FROM @Categorias WHERE Nombre = N'Impresion y oficina'), 'SIL-ERG-001', N'Silla Ergonomica Demo', N'Silla de oficina para el catalogo academico.', 780.00, 2),
        ((SELECT CategoriaID FROM @Categorias WHERE Nombre = N'Redes'), 'CBL-HDMI-001', N'Cable HDMI 2m', N'Cable HDMI ficticio de dos metros.', 40.00, 10);

    DECLARE @CompraID INT;

    INSERT dbo.Compra
        (ProveedorID, EmpleadoID, NumeroDocumentoProveedor, FechaCompra, FechaRecepcion, Estado)
    VALUES
        ((SELECT ProveedorID FROM @Proveedores WHERE RUC = '20000000001'),
         (SELECT EmpleadoID FROM @Empleados WHERE NumeroDocumento = 'EMP-TEST-0001'),
         'FIC-CP-0001', '2025-01-05T09:00:00', '2025-01-06T10:00:00', 'Recibida');
    SET @CompraID = CONVERT(INT, SCOPE_IDENTITY());
    INSERT dbo.DetalleCompra (CompraID, NumeroLinea, ProductoID, Cantidad, CostoUnitario)
    VALUES
        (@CompraID, 1, (SELECT ProductoID FROM @Productos WHERE SKU = 'LAP-N14-001'), 4, 3500.00),
        (@CompraID, 2, (SELECT ProductoID FROM @Productos WHERE SKU = 'MON-24-001'), 4, 450.00),
        (@CompraID, 3, (SELECT ProductoID FROM @Productos WHERE SKU = 'TEC-MEC-001'), 10, 120.00),
        (@CompraID, 4, (SELECT ProductoID FROM @Productos WHERE SKU = 'MOU-OPT-001'), 15, 40.00);

    INSERT dbo.Compra
        (ProveedorID, EmpleadoID, NumeroDocumentoProveedor, FechaCompra, FechaRecepcion, Estado)
    VALUES
        ((SELECT ProveedorID FROM @Proveedores WHERE RUC = '20000000002'),
         (SELECT EmpleadoID FROM @Empleados WHERE NumeroDocumento = 'EMP-TEST-0002'),
         'FIC-CP-0002', '2025-02-02T09:30:00', '2025-02-03T11:00:00', 'Recibida');
    SET @CompraID = CONVERT(INT, SCOPE_IDENTITY());
    INSERT dbo.DetalleCompra (CompraID, NumeroLinea, ProductoID, Cantidad, CostoUnitario)
    VALUES
        (@CompraID, 1, (SELECT ProductoID FROM @Productos WHERE SKU = 'SSD-1TB-001'), 8, 250.00),
        (@CompraID, 2, (SELECT ProductoID FROM @Productos WHERE SKU = 'RTR-W6-001'), 5, 360.00),
        (@CompraID, 3, (SELECT ProductoID FROM @Productos WHERE SKU = 'CAM-HD-001'), 6, 95.00);

    INSERT dbo.Compra
        (ProveedorID, EmpleadoID, NumeroDocumentoProveedor, FechaCompra, FechaRecepcion, Estado)
    VALUES
        ((SELECT ProveedorID FROM @Proveedores WHERE RUC = '20000000003'),
         (SELECT EmpleadoID FROM @Empleados WHERE NumeroDocumento = 'EMP-TEST-0003'),
         'FIC-CP-0003', '2025-03-01T10:00:00', '2025-03-02T12:00:00', 'Recibida');
    SET @CompraID = CONVERT(INT, SCOPE_IDENTITY());
    INSERT dbo.DetalleCompra (CompraID, NumeroLinea, ProductoID, Cantidad, CostoUnitario)
    VALUES
        (@CompraID, 1, (SELECT ProductoID FROM @Productos WHERE SKU = 'LAP-N14-001'), 6, 3480.00),
        (@CompraID, 2, (SELECT ProductoID FROM @Productos WHERE SKU = 'MON-24-001'), 4, 445.00),
        (@CompraID, 3, (SELECT ProductoID FROM @Productos WHERE SKU = 'IMP-LAS-001'), 5, 760.00),
        (@CompraID, 4, (SELECT ProductoID FROM @Productos WHERE SKU = 'CBL-HDMI-001'), 20, 18.00);

    INSERT dbo.Compra
        (ProveedorID, EmpleadoID, NumeroDocumentoProveedor, FechaCompra, FechaRecepcion, Estado)
    VALUES
        ((SELECT ProveedorID FROM @Proveedores WHERE RUC = '20000000004'),
         (SELECT EmpleadoID FROM @Empleados WHERE NumeroDocumento = 'EMP-TEST-0004'),
         'FIC-CP-0004', '2025-04-01T08:45:00', '2025-04-02T10:30:00', 'Recibida');
    SET @CompraID = CONVERT(INT, SCOPE_IDENTITY());
    INSERT dbo.DetalleCompra (CompraID, NumeroLinea, ProductoID, Cantidad, CostoUnitario)
    VALUES
        (@CompraID, 1, (SELECT ProductoID FROM @Productos WHERE SKU = 'TEC-MEC-001'), 10, 118.00),
        (@CompraID, 2, (SELECT ProductoID FROM @Productos WHERE SKU = 'MOU-OPT-001'), 15, 39.00),
        (@CompraID, 3, (SELECT ProductoID FROM @Productos WHERE SKU = 'SSD-1TB-001'), 7, 248.00),
        (@CompraID, 4, (SELECT ProductoID FROM @Productos WHERE SKU = 'CAM-HD-001'), 8, 92.00),
        (@CompraID, 5, (SELECT ProductoID FROM @Productos WHERE SKU = 'SIL-ERG-001'), 6, 510.00),
        (@CompraID, 6, (SELECT ProductoID FROM @Productos WHERE SKU = 'CBL-HDMI-001'), 20, 17.50);

    INSERT dbo.Compra
        (ProveedorID, EmpleadoID, NumeroDocumentoProveedor, FechaCompra, FechaRecepcion, Estado)
    VALUES
        ((SELECT ProveedorID FROM @Proveedores WHERE RUC = '20000000005'),
         (SELECT EmpleadoID FROM @Empleados WHERE NumeroDocumento = 'EMP-TEST-0005'),
         'FIC-CP-0005', '2025-05-01T09:15:00', '2025-05-02T11:15:00', 'Recibida');
    SET @CompraID = CONVERT(INT, SCOPE_IDENTITY());
    INSERT dbo.DetalleCompra (CompraID, NumeroLinea, ProductoID, Cantidad, CostoUnitario)
    VALUES
        (@CompraID, 1, (SELECT ProductoID FROM @Productos WHERE SKU = 'MON-24-001'), 4, 440.00),
        (@CompraID, 2, (SELECT ProductoID FROM @Productos WHERE SKU = 'RTR-W6-001'), 3, 355.00);

    INSERT dbo.Compra
        (ProveedorID, EmpleadoID, NumeroDocumentoProveedor, FechaCompra, FechaRecepcion, Estado)
    VALUES
        ((SELECT ProveedorID FROM @Proveedores WHERE RUC = '20000000001'),
         (SELECT EmpleadoID FROM @Empleados WHERE NumeroDocumento = 'EMP-TEST-0001'),
         'FIC-CP-0006', '2025-06-01T09:00:00', NULL, 'Registrada');
    SET @CompraID = CONVERT(INT, SCOPE_IDENTITY());
    INSERT dbo.DetalleCompra (CompraID, NumeroLinea, ProductoID, Cantidad, CostoUnitario)
    VALUES
        (@CompraID, 1, (SELECT ProductoID FROM @Productos WHERE SKU = 'LAP-N14-001'), 5, 3490.00);

    INSERT dbo.Compra
        (ProveedorID, EmpleadoID, NumeroDocumentoProveedor, FechaCompra, FechaRecepcion, Estado)
    VALUES
        ((SELECT ProveedorID FROM @Proveedores WHERE RUC = '20000000002'),
         (SELECT EmpleadoID FROM @Empleados WHERE NumeroDocumento = 'EMP-TEST-0002'),
         'FIC-CP-0007', '2025-06-10T09:00:00', NULL, 'Anulada');
    SET @CompraID = CONVERT(INT, SCOPE_IDENTITY());
    INSERT dbo.DetalleCompra (CompraID, NumeroLinea, ProductoID, Cantidad, CostoUnitario)
    VALUES
        (@CompraID, 1, (SELECT ProductoID FROM @Productos WHERE SKU = 'TEC-MEC-001'), 100, 110.00);

    DECLARE @VentaID INT;

    INSERT dbo.Venta (ClienteID, EmpleadoID, FechaVenta, Estado)
    VALUES
        ((SELECT ClienteID FROM @Clientes WHERE NumeroDocumento = 'DOC-P-0001'),
         (SELECT EmpleadoID FROM @Empleados WHERE NumeroDocumento = 'EMP-TEST-0001'),
         '2025-01-10T11:30:00', 'Completada');
    SET @VentaID = CONVERT(INT, SCOPE_IDENTITY());
    INSERT dbo.DetalleVenta (VentaID, NumeroLinea, ProductoID, Cantidad, PrecioUnitario)
    VALUES
        (@VentaID, 1, (SELECT ProductoID FROM @Productos WHERE SKU = 'LAP-N14-001'), 1, 4200.00),
        (@VentaID, 2, (SELECT ProductoID FROM @Productos WHERE SKU = 'MON-24-001'), 1, 650.00);

    INSERT dbo.Venta (ClienteID, EmpleadoID, FechaVenta, Estado)
    VALUES
        ((SELECT ClienteID FROM @Clientes WHERE NumeroDocumento = 'DOC-P-0002'),
         (SELECT EmpleadoID FROM @Empleados WHERE NumeroDocumento = 'EMP-TEST-0002'),
         '2025-01-18T14:10:00', 'Completada');
    SET @VentaID = CONVERT(INT, SCOPE_IDENTITY());
    INSERT dbo.DetalleVenta (VentaID, NumeroLinea, ProductoID, Cantidad, PrecioUnitario)
    VALUES
        (@VentaID, 1, (SELECT ProductoID FROM @Productos WHERE SKU = 'TEC-MEC-001'), 2, 220.00),
        (@VentaID, 2, (SELECT ProductoID FROM @Productos WHERE SKU = 'MOU-OPT-001'), 1, 85.00);

    INSERT dbo.Venta (ClienteID, EmpleadoID, FechaVenta, Estado)
    VALUES
        ((SELECT ClienteID FROM @Clientes WHERE NumeroDocumento = 'DOC-E-0001'),
         (SELECT EmpleadoID FROM @Empleados WHERE NumeroDocumento = 'EMP-TEST-0003'),
         '2025-02-05T10:20:00', 'Completada');
    SET @VentaID = CONVERT(INT, SCOPE_IDENTITY());
    INSERT dbo.DetalleVenta (VentaID, NumeroLinea, ProductoID, Cantidad, PrecioUnitario)
    VALUES
        (@VentaID, 1, (SELECT ProductoID FROM @Productos WHERE SKU = 'LAP-N14-001'), 1, 4100.00),
        (@VentaID, 2, (SELECT ProductoID FROM @Productos WHERE SKU = 'SSD-1TB-001'), 2, 390.00);

    INSERT dbo.Venta (ClienteID, EmpleadoID, FechaVenta, Estado)
    VALUES
        ((SELECT ClienteID FROM @Clientes WHERE NumeroDocumento = 'DOC-P-0003'),
         (SELECT EmpleadoID FROM @Empleados WHERE NumeroDocumento = 'EMP-TEST-0004'),
         '2025-02-15T16:00:00', 'Completada');
    SET @VentaID = CONVERT(INT, SCOPE_IDENTITY());
    INSERT dbo.DetalleVenta (VentaID, NumeroLinea, ProductoID, Cantidad, PrecioUnitario)
    VALUES
        (@VentaID, 1, (SELECT ProductoID FROM @Productos WHERE SKU = 'MON-24-001'), 2, 650.00),
        (@VentaID, 2, (SELECT ProductoID FROM @Productos WHERE SKU = 'RTR-W6-001'), 1, 540.00),
        (@VentaID, 3, (SELECT ProductoID FROM @Productos WHERE SKU = 'CBL-HDMI-001'), 2, 40.00);

    INSERT dbo.Venta (ClienteID, EmpleadoID, FechaVenta, Estado)
    VALUES
        ((SELECT ClienteID FROM @Clientes WHERE NumeroDocumento = 'DOC-P-0004'),
         (SELECT EmpleadoID FROM @Empleados WHERE NumeroDocumento = 'EMP-TEST-0005'),
         '2025-03-03T09:45:00', 'Completada');
    SET @VentaID = CONVERT(INT, SCOPE_IDENTITY());
    INSERT dbo.DetalleVenta (VentaID, NumeroLinea, ProductoID, Cantidad, PrecioUnitario)
    VALUES
        (@VentaID, 1, (SELECT ProductoID FROM @Productos WHERE SKU = 'IMP-LAS-001'), 1, 1050.00),
        (@VentaID, 2, (SELECT ProductoID FROM @Productos WHERE SKU = 'CAM-HD-001'), 1, 180.00);

    INSERT dbo.Venta (ClienteID, EmpleadoID, FechaVenta, Estado)
    VALUES
        ((SELECT ClienteID FROM @Clientes WHERE NumeroDocumento = 'DOC-E-0002'),
         (SELECT EmpleadoID FROM @Empleados WHERE NumeroDocumento = 'EMP-TEST-0001'),
         '2025-03-20T13:25:00', 'Completada');
    SET @VentaID = CONVERT(INT, SCOPE_IDENTITY());
    INSERT dbo.DetalleVenta (VentaID, NumeroLinea, ProductoID, Cantidad, PrecioUnitario)
    VALUES
        (@VentaID, 1, (SELECT ProductoID FROM @Productos WHERE SKU = 'LAP-N14-001'), 1, 4200.00),
        (@VentaID, 2, (SELECT ProductoID FROM @Productos WHERE SKU = 'TEC-MEC-001'), 3, 220.00),
        (@VentaID, 3, (SELECT ProductoID FROM @Productos WHERE SKU = 'MOU-OPT-001'), 3, 85.00);

    INSERT dbo.Venta (ClienteID, EmpleadoID, FechaVenta, Estado)
    VALUES
        ((SELECT ClienteID FROM @Clientes WHERE NumeroDocumento = 'DOC-E-0003'),
         (SELECT EmpleadoID FROM @Empleados WHERE NumeroDocumento = 'EMP-TEST-0002'),
         '2025-04-04T10:05:00', 'Completada');
    SET @VentaID = CONVERT(INT, SCOPE_IDENTITY());
    INSERT dbo.DetalleVenta (VentaID, NumeroLinea, ProductoID, Cantidad, PrecioUnitario)
    VALUES
        (@VentaID, 1, (SELECT ProductoID FROM @Productos WHERE SKU = 'MON-24-001'), 2, 650.00),
        (@VentaID, 2, (SELECT ProductoID FROM @Productos WHERE SKU = 'SSD-1TB-001'), 2, 390.00),
        (@VentaID, 3, (SELECT ProductoID FROM @Productos WHERE SKU = 'SIL-ERG-001'), 1, 780.00);

    INSERT dbo.Venta (ClienteID, EmpleadoID, FechaVenta, Estado)
    VALUES
        ((SELECT ClienteID FROM @Clientes WHERE NumeroDocumento = 'DOC-P-0005'),
         (SELECT EmpleadoID FROM @Empleados WHERE NumeroDocumento = 'EMP-TEST-0003'),
         '2025-04-17T15:40:00', 'Completada');
    SET @VentaID = CONVERT(INT, SCOPE_IDENTITY());
    INSERT dbo.DetalleVenta (VentaID, NumeroLinea, ProductoID, Cantidad, PrecioUnitario)
    VALUES
        (@VentaID, 1, (SELECT ProductoID FROM @Productos WHERE SKU = 'MOU-OPT-001'), 4, 85.00),
        (@VentaID, 2, (SELECT ProductoID FROM @Productos WHERE SKU = 'CAM-HD-001'), 2, 180.00),
        (@VentaID, 3, (SELECT ProductoID FROM @Productos WHERE SKU = 'CBL-HDMI-001'), 5, 40.00);

    INSERT dbo.Venta (ClienteID, EmpleadoID, FechaVenta, Estado)
    VALUES
        ((SELECT ClienteID FROM @Clientes WHERE NumeroDocumento = 'DOC-P-0001'),
         (SELECT EmpleadoID FROM @Empleados WHERE NumeroDocumento = 'EMP-TEST-0004'),
         '2025-05-02T11:00:00', 'Completada');
    SET @VentaID = CONVERT(INT, SCOPE_IDENTITY());
    INSERT dbo.DetalleVenta (VentaID, NumeroLinea, ProductoID, Cantidad, PrecioUnitario)
    VALUES
        (@VentaID, 1, (SELECT ProductoID FROM @Productos WHERE SKU = 'LAP-N14-001'), 1, 4200.00),
        (@VentaID, 2, (SELECT ProductoID FROM @Productos WHERE SKU = 'MON-24-001'), 1, 650.00),
        (@VentaID, 3, (SELECT ProductoID FROM @Productos WHERE SKU = 'TEC-MEC-001'), 4, 220.00);

    INSERT dbo.Venta (ClienteID, EmpleadoID, FechaVenta, Estado)
    VALUES
        ((SELECT ClienteID FROM @Clientes WHERE NumeroDocumento = 'DOC-P-0002'),
         (SELECT EmpleadoID FROM @Empleados WHERE NumeroDocumento = 'EMP-TEST-0005'),
         '2025-05-15T12:35:00', 'Completada');
    SET @VentaID = CONVERT(INT, SCOPE_IDENTITY());
    INSERT dbo.DetalleVenta (VentaID, NumeroLinea, ProductoID, Cantidad, PrecioUnitario)
    VALUES
        (@VentaID, 1, (SELECT ProductoID FROM @Productos WHERE SKU = 'SSD-1TB-001'), 3, 390.00),
        (@VentaID, 2, (SELECT ProductoID FROM @Productos WHERE SKU = 'RTR-W6-001'), 2, 540.00),
        (@VentaID, 3, (SELECT ProductoID FROM @Productos WHERE SKU = 'IMP-LAS-001'), 1, 1050.00);

    INSERT dbo.Venta (ClienteID, EmpleadoID, FechaVenta, Estado)
    VALUES
        ((SELECT ClienteID FROM @Clientes WHERE NumeroDocumento = 'DOC-E-0001'),
         (SELECT EmpleadoID FROM @Empleados WHERE NumeroDocumento = 'EMP-TEST-0001'),
         '2025-06-08T09:20:00', 'Completada');
    SET @VentaID = CONVERT(INT, SCOPE_IDENTITY());
    INSERT dbo.DetalleVenta (VentaID, NumeroLinea, ProductoID, Cantidad, PrecioUnitario)
    VALUES
        (@VentaID, 1, (SELECT ProductoID FROM @Productos WHERE SKU = 'LAP-N14-001'), 1, 4200.00),
        (@VentaID, 2, (SELECT ProductoID FROM @Productos WHERE SKU = 'MON-24-001'), 1, 650.00),
        (@VentaID, 3, (SELECT ProductoID FROM @Productos WHERE SKU = 'MOU-OPT-001'), 2, 85.00);

    INSERT dbo.Venta (ClienteID, EmpleadoID, FechaVenta, Estado)
    VALUES
        ((SELECT ClienteID FROM @Clientes WHERE NumeroDocumento = 'DOC-P-0003'),
         (SELECT EmpleadoID FROM @Empleados WHERE NumeroDocumento = 'EMP-TEST-0002'),
         '2025-06-21T16:15:00', 'Completada');
    SET @VentaID = CONVERT(INT, SCOPE_IDENTITY());
    INSERT dbo.DetalleVenta (VentaID, NumeroLinea, ProductoID, Cantidad, PrecioUnitario)
    VALUES
        (@VentaID, 1, (SELECT ProductoID FROM @Productos WHERE SKU = 'MON-24-001'), 1, 650.00),
        (@VentaID, 2, (SELECT ProductoID FROM @Productos WHERE SKU = 'TEC-MEC-001'), 6, 220.00),
        (@VentaID, 3, (SELECT ProductoID FROM @Productos WHERE SKU = 'MOU-OPT-001'), 15, 85.00);

    INSERT dbo.Venta (ClienteID, EmpleadoID, FechaVenta, Estado)
    VALUES
        ((SELECT ClienteID FROM @Clientes WHERE NumeroDocumento = 'DOC-P-0004'),
         (SELECT EmpleadoID FROM @Empleados WHERE NumeroDocumento = 'EMP-TEST-0003'),
         '2025-06-25T10:00:00', 'Anulada');
    SET @VentaID = CONVERT(INT, SCOPE_IDENTITY());
    INSERT dbo.DetalleVenta (VentaID, NumeroLinea, ProductoID, Cantidad, PrecioUnitario)
    VALUES
        (@VentaID, 1, (SELECT ProductoID FROM @Productos WHERE SKU = 'LAP-N14-001'), 2, 4200.00),
        (@VentaID, 2, (SELECT ProductoID FROM @Productos WHERE SKU = 'MON-24-001'), 1, 650.00);

    COMMIT TRANSACTION;
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0
        ROLLBACK TRANSACTION;

    THROW;
END CATCH;
GO
