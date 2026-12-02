/*
    Proyecto: Nexo Andino Tecnologia
    Script: crear las tablas, claves primarias y restricciones de columna.
    Requisito: ejecutar primero 01_Crear_Base_Datos.sql.
    Las claves foraneas se agregan en 03_Crear_Relaciones.sql.
*/

USE [NexoAndinoDB];
GO

CREATE TABLE dbo.Cliente
(
    ClienteID          INT IDENTITY(1,1) NOT NULL,
    TipoCliente        CHAR(1) NOT NULL,
    NumeroDocumento   VARCHAR(15) NOT NULL,
    NombreRazonSocial NVARCHAR(120) NOT NULL,
    Email              NVARCHAR(254) NULL,
    Telefono           VARCHAR(20) NULL,
    Direccion          NVARCHAR(200) NULL,
    FechaRegistro      DATETIME2(0) NOT NULL
        CONSTRAINT DF_Cliente_FechaRegistro DEFAULT (SYSDATETIME()),

    CONSTRAINT PK_Cliente PRIMARY KEY (ClienteID),
    CONSTRAINT UQ_Cliente_NumeroDocumento UNIQUE (NumeroDocumento),
    CONSTRAINT CK_Cliente_TipoCliente CHECK (TipoCliente IN ('P', 'E'))
);
GO

CREATE TABLE dbo.Empleado
(
    EmpleadoID         INT IDENTITY(1,1) NOT NULL,
    NumeroDocumento   VARCHAR(15) NOT NULL,
    Nombres            NVARCHAR(80) NOT NULL,
    Apellidos          NVARCHAR(80) NOT NULL,
    Correo             NVARCHAR(254) NOT NULL,
    Puesto             NVARCHAR(60) NOT NULL,
    Salario            DECIMAL(10,2) NOT NULL,
    FechaContratacion  DATE NOT NULL,
    Activo             BIT NOT NULL
        CONSTRAINT DF_Empleado_Activo DEFAULT (1),

    CONSTRAINT PK_Empleado PRIMARY KEY (EmpleadoID),
    CONSTRAINT UQ_Empleado_NumeroDocumento UNIQUE (NumeroDocumento),
    CONSTRAINT UQ_Empleado_Correo UNIQUE (Correo),
    CONSTRAINT CK_Empleado_Salario CHECK (Salario >= 0)
);
GO

CREATE TABLE dbo.Proveedor
(
    ProveedorID INT IDENTITY(1,1) NOT NULL,
    RUC         VARCHAR(11) NOT NULL,
    RazonSocial NVARCHAR(140) NOT NULL,
    Email       NVARCHAR(254) NULL,
    Telefono    VARCHAR(20) NULL,
    Direccion   NVARCHAR(200) NULL,
    Activo      BIT NOT NULL
        CONSTRAINT DF_Proveedor_Activo DEFAULT (1),

    CONSTRAINT PK_Proveedor PRIMARY KEY (ProveedorID),
    CONSTRAINT UQ_Proveedor_RUC UNIQUE (RUC),
    CONSTRAINT CK_Proveedor_RUC_Formato
        CHECK (LEN(RUC) = 11 AND RUC NOT LIKE '%[^0-9]%')
);
GO

CREATE TABLE dbo.Categoria
(
    CategoriaID INT IDENTITY(1,1) NOT NULL,
    Nombre      NVARCHAR(80) NOT NULL,
    Descripcion NVARCHAR(250) NULL,
    Activa      BIT NOT NULL
        CONSTRAINT DF_Categoria_Activa DEFAULT (1),

    CONSTRAINT PK_Categoria PRIMARY KEY (CategoriaID),
    CONSTRAINT UQ_Categoria_Nombre UNIQUE (Nombre)
);
GO

CREATE TABLE dbo.Producto
(
    ProductoID  INT IDENTITY(1,1) NOT NULL,
    CategoriaID INT NOT NULL,
    SKU         VARCHAR(30) NOT NULL,
    Nombre      NVARCHAR(120) NOT NULL,
    Descripcion NVARCHAR(300) NULL,
    PrecioVenta DECIMAL(10,2) NOT NULL,
    StockMinimo INT NOT NULL
        CONSTRAINT DF_Producto_StockMinimo DEFAULT (0),
    Activo      BIT NOT NULL
        CONSTRAINT DF_Producto_Activo DEFAULT (1),

    CONSTRAINT PK_Producto PRIMARY KEY (ProductoID),
    CONSTRAINT UQ_Producto_SKU UNIQUE (SKU),
    CONSTRAINT CK_Producto_PrecioVenta CHECK (PrecioVenta >= 0),
    CONSTRAINT CK_Producto_StockMinimo CHECK (StockMinimo >= 0)
);
GO

CREATE TABLE dbo.Compra
(
    CompraID                  INT IDENTITY(1,1) NOT NULL,
    ProveedorID               INT NOT NULL,
    EmpleadoID                INT NOT NULL,
    NumeroDocumentoProveedor  VARCHAR(30) NOT NULL,
    FechaCompra               DATETIME2(0) NOT NULL
        CONSTRAINT DF_Compra_FechaCompra DEFAULT (SYSDATETIME()),
    FechaRecepcion            DATETIME2(0) NULL,
    Estado                    VARCHAR(12) NOT NULL
        CONSTRAINT DF_Compra_Estado DEFAULT ('Registrada'),

    CONSTRAINT PK_Compra PRIMARY KEY (CompraID),
    CONSTRAINT UQ_Compra_Proveedor_Documento
        UNIQUE (ProveedorID, NumeroDocumentoProveedor),
    CONSTRAINT CK_Compra_Estado
        CHECK (Estado IN ('Registrada', 'Recibida', 'Anulada')),
    CONSTRAINT CK_Compra_Recibida_Fecha
        CHECK (Estado <> 'Recibida' OR FechaRecepcion IS NOT NULL)
);
GO

CREATE TABLE dbo.DetalleCompra
(
    CompraID      INT NOT NULL,
    NumeroLinea   SMALLINT NOT NULL,
    ProductoID    INT NOT NULL,
    Cantidad      INT NOT NULL,
    CostoUnitario DECIMAL(10,2) NOT NULL,

    CONSTRAINT PK_DetalleCompra PRIMARY KEY (CompraID, NumeroLinea),
    CONSTRAINT CK_DetalleCompra_NumeroLinea CHECK (NumeroLinea > 0),
    CONSTRAINT CK_DetalleCompra_Cantidad CHECK (Cantidad > 0),
    CONSTRAINT CK_DetalleCompra_CostoUnitario CHECK (CostoUnitario >= 0)
);
GO

CREATE TABLE dbo.Venta
(
    VentaID    INT IDENTITY(1,1) NOT NULL,
    ClienteID  INT NOT NULL,
    EmpleadoID INT NOT NULL,
    FechaVenta DATETIME2(0) NOT NULL
        CONSTRAINT DF_Venta_FechaVenta DEFAULT (SYSDATETIME()),
    Estado     VARCHAR(12) NOT NULL
        CONSTRAINT DF_Venta_Estado DEFAULT ('Completada'),

    CONSTRAINT PK_Venta PRIMARY KEY (VentaID),
    CONSTRAINT CK_Venta_Estado CHECK (Estado IN ('Completada', 'Anulada'))
);
GO

CREATE TABLE dbo.DetalleVenta
(
    VentaID        INT NOT NULL,
    NumeroLinea    SMALLINT NOT NULL,
    ProductoID     INT NOT NULL,
    Cantidad       INT NOT NULL,
    PrecioUnitario DECIMAL(10,2) NOT NULL,

    CONSTRAINT PK_DetalleVenta PRIMARY KEY (VentaID, NumeroLinea),
    CONSTRAINT CK_DetalleVenta_NumeroLinea CHECK (NumeroLinea > 0),
    CONSTRAINT CK_DetalleVenta_Cantidad CHECK (Cantidad > 0),
    CONSTRAINT CK_DetalleVenta_PrecioUnitario CHECK (PrecioUnitario >= 0)
);
GO
