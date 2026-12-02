/*
    Proyecto: Nexo Andino Tecnologia
    Script: agregar las claves foraneas.
    Requisito: ejecutar despues de 02_Crear_Tablas.sql.
    Las claves usan NO ACTION: el historial no se elimina en cascada.
*/

USE [NexoAndinoDB];
GO

IF NOT EXISTS
(
    SELECT 1
    FROM sys.foreign_keys
    WHERE name = N'FK_Producto_Categoria'
      AND parent_object_id = OBJECT_ID(N'dbo.Producto')
)
BEGIN
    ALTER TABLE dbo.Producto WITH CHECK
        ADD CONSTRAINT FK_Producto_Categoria
        FOREIGN KEY (CategoriaID)
        REFERENCES dbo.Categoria (CategoriaID)
        ON DELETE NO ACTION
        ON UPDATE NO ACTION;
END;
ALTER TABLE dbo.Producto CHECK CONSTRAINT FK_Producto_Categoria;
GO

IF NOT EXISTS
(
    SELECT 1
    FROM sys.foreign_keys
    WHERE name = N'FK_Compra_Proveedor'
      AND parent_object_id = OBJECT_ID(N'dbo.Compra')
)
BEGIN
    ALTER TABLE dbo.Compra WITH CHECK
        ADD CONSTRAINT FK_Compra_Proveedor
        FOREIGN KEY (ProveedorID)
        REFERENCES dbo.Proveedor (ProveedorID)
        ON DELETE NO ACTION
        ON UPDATE NO ACTION;
END;
ALTER TABLE dbo.Compra CHECK CONSTRAINT FK_Compra_Proveedor;
GO

IF NOT EXISTS
(
    SELECT 1
    FROM sys.foreign_keys
    WHERE name = N'FK_Compra_Empleado'
      AND parent_object_id = OBJECT_ID(N'dbo.Compra')
)
BEGIN
    ALTER TABLE dbo.Compra WITH CHECK
        ADD CONSTRAINT FK_Compra_Empleado
        FOREIGN KEY (EmpleadoID)
        REFERENCES dbo.Empleado (EmpleadoID)
        ON DELETE NO ACTION
        ON UPDATE NO ACTION;
END;
ALTER TABLE dbo.Compra CHECK CONSTRAINT FK_Compra_Empleado;
GO

IF NOT EXISTS
(
    SELECT 1
    FROM sys.foreign_keys
    WHERE name = N'FK_DetalleCompra_Compra'
      AND parent_object_id = OBJECT_ID(N'dbo.DetalleCompra')
)
BEGIN
    ALTER TABLE dbo.DetalleCompra WITH CHECK
        ADD CONSTRAINT FK_DetalleCompra_Compra
        FOREIGN KEY (CompraID)
        REFERENCES dbo.Compra (CompraID)
        ON DELETE NO ACTION
        ON UPDATE NO ACTION;
END;
ALTER TABLE dbo.DetalleCompra CHECK CONSTRAINT FK_DetalleCompra_Compra;
GO

IF NOT EXISTS
(
    SELECT 1
    FROM sys.foreign_keys
    WHERE name = N'FK_DetalleCompra_Producto'
      AND parent_object_id = OBJECT_ID(N'dbo.DetalleCompra')
)
BEGIN
    ALTER TABLE dbo.DetalleCompra WITH CHECK
        ADD CONSTRAINT FK_DetalleCompra_Producto
        FOREIGN KEY (ProductoID)
        REFERENCES dbo.Producto (ProductoID)
        ON DELETE NO ACTION
        ON UPDATE NO ACTION;
END;
ALTER TABLE dbo.DetalleCompra CHECK CONSTRAINT FK_DetalleCompra_Producto;
GO

IF NOT EXISTS
(
    SELECT 1
    FROM sys.foreign_keys
    WHERE name = N'FK_Venta_Cliente'
      AND parent_object_id = OBJECT_ID(N'dbo.Venta')
)
BEGIN
    ALTER TABLE dbo.Venta WITH CHECK
        ADD CONSTRAINT FK_Venta_Cliente
        FOREIGN KEY (ClienteID)
        REFERENCES dbo.Cliente (ClienteID)
        ON DELETE NO ACTION
        ON UPDATE NO ACTION;
END;
ALTER TABLE dbo.Venta CHECK CONSTRAINT FK_Venta_Cliente;
GO

IF NOT EXISTS
(
    SELECT 1
    FROM sys.foreign_keys
    WHERE name = N'FK_Venta_Empleado'
      AND parent_object_id = OBJECT_ID(N'dbo.Venta')
)
BEGIN
    ALTER TABLE dbo.Venta WITH CHECK
        ADD CONSTRAINT FK_Venta_Empleado
        FOREIGN KEY (EmpleadoID)
        REFERENCES dbo.Empleado (EmpleadoID)
        ON DELETE NO ACTION
        ON UPDATE NO ACTION;
END;
ALTER TABLE dbo.Venta CHECK CONSTRAINT FK_Venta_Empleado;
GO

IF NOT EXISTS
(
    SELECT 1
    FROM sys.foreign_keys
    WHERE name = N'FK_DetalleVenta_Venta'
      AND parent_object_id = OBJECT_ID(N'dbo.DetalleVenta')
)
BEGIN
    ALTER TABLE dbo.DetalleVenta WITH CHECK
        ADD CONSTRAINT FK_DetalleVenta_Venta
        FOREIGN KEY (VentaID)
        REFERENCES dbo.Venta (VentaID)
        ON DELETE NO ACTION
        ON UPDATE NO ACTION;
END;
ALTER TABLE dbo.DetalleVenta CHECK CONSTRAINT FK_DetalleVenta_Venta;
GO

IF NOT EXISTS
(
    SELECT 1
    FROM sys.foreign_keys
    WHERE name = N'FK_DetalleVenta_Producto'
      AND parent_object_id = OBJECT_ID(N'dbo.DetalleVenta')
)
BEGIN
    ALTER TABLE dbo.DetalleVenta WITH CHECK
        ADD CONSTRAINT FK_DetalleVenta_Producto
        FOREIGN KEY (ProductoID)
        REFERENCES dbo.Producto (ProductoID)
        ON DELETE NO ACTION
        ON UPDATE NO ACTION;
END;
ALTER TABLE dbo.DetalleVenta CHECK CONSTRAINT FK_DetalleVenta_Producto;
GO
