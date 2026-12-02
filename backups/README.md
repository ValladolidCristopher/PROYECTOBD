# Respaldo y restauración

Los archivos `.bak` contienen la base completa y no deben subirse a GitHub. Este proyecto usa datos ficticios, pero conserva la misma precaución para respaldos futuros. Los archivos `.bak`, `.trn`, `.mdf` y `.ldf` están excluidos en el `.gitignore` del proyecto.

## Crear un respaldo full en PC 1

1. En PC 1, acuerda una carpeta de respaldo local, por ejemplo `C:\SQLBackups`.
2. Asegúrate de que la carpeta exista y que la cuenta del servicio SQL Server tenga permiso de escritura. La cuenta que ejecuta SSMS no necesariamente es la cuenta del servicio.
3. En SSMS, conecta con permisos de respaldo y ejecuta un nombre único con fecha/hora. Cambia la ruta y el nombre para cada respaldo; no uses un nombre existente.

```sql
BACKUP DATABASE [NexoAndinoDB]
TO DISK = N'C:\SQLBackups\NexoAndinoDB_full_20261130_230000.bak'
WITH CHECKSUM, STATS = 10;
GO

RESTORE VERIFYONLY
FROM DISK = N'C:\SQLBackups\NexoAndinoDB_full_20261130_230000.bak'
WITH CHECKSUM;
GO
```

`RESTORE VERIFYONLY` valida que el conjunto de respaldo pueda leerse, pero no sustituye una prueba real de restauración. Una copia debe probarse restaurándola en una base separada.

También se puede usar SSMS: clic derecho en `NexoAndinoDB` > **Tasks** > **Back Up...** > tipo **Full** > agrega un archivo `.bak` con un nombre único. En **Media Options**, no agregues el respaldo a un archivo antiguo.

## Copiar y restaurar en otra computadora

1. PC 2 necesita SQL Server Database Engine para alojar una restauración; SSMS por sí solo es solo cliente. Instala la misma versión de SQL Server o una versión más nueva. Un respaldo de una versión más nueva no se puede restaurar en una versión anterior.
2. Transfiere el `.bak` usando un medio autorizado. No lo publiques en GitHub. En la computadora destino, cópialo a una carpeta legible por la cuenta del servicio SQL Server.
3. En SSMS conectado a la instancia destino, revisa los nombres lógicos y las rutas del respaldo:

```sql
RESTORE FILELISTONLY
FROM DISK = N'C:\SQLBackups\NexoAndinoDB_full_20261130_230000.bak';
GO
```

4. Restaura con un nombre nuevo para evitar sobrescribir una base existente. Sustituye los nombres lógicos por los valores de `RESTORE FILELISTONLY` y elige rutas de datos que existan y sean escribibles por el servicio:

```sql
RESTORE DATABASE [NexoAndinoDB_Recuperada]
FROM DISK = N'C:\SQLBackups\NexoAndinoDB_full_20261130_230000.bak'
WITH
    MOVE N'<nombre_logico_datos>' TO N'C:\SQLData\NexoAndinoDB_Recuperada.mdf',
    MOVE N'<nombre_logico_log>' TO N'C:\SQLData\NexoAndinoDB_Recuperada_log.ldf',
    CHECKSUM,
    RECOVERY,
    STATS = 10;
GO
```

Los valores entre `< >` son marcadores que debes reemplazar antes de ejecutar. Si se usa la interfaz de SSMS: clic derecho en **Databases** > **Restore Database...** > **Device** > selecciona el `.bak`; usa un nombre nuevo y revisa la pestaña **Files** para evitar colisiones de rutas.

5. Refresca **Databases** y valida que la restauración terminó. Comprueba tablas y datos con una consulta, por ejemplo:

```sql
USE [NexoAndinoDB_Recuperada];
GO
SELECT COUNT(*) AS TotalProductos FROM dbo.Producto;
SELECT COUNT(*) AS TotalVentas FROM dbo.Venta;
GO
```

## Diferencia entre scripts, respaldo y GitHub

- **Scripts SQL:** describen cómo crear objetos o consultar datos. Son archivos de texto que se pueden revisar, versionar y ejecutar para reconstruir el esquema; el script de inserción solo crea los datos de prueba incluidos.
- **Respaldo `.bak`:** captura la base y sus datos en un momento específico. Sirve para recuperar o mover una base, pero es binario y no es adecuado para revisar cambios en Git.
- **GitHub:** guarda y versiona el código y la documentación. No ejecuta SQL Server, no es un sistema de respaldo de base de datos y no debe contener secretos ni archivos `.bak`.
