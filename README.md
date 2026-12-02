# Nexo Andino Tecnología - Proyecto SQL Server

Proyecto académico ficticio para administrar clientes, productos, compras, ventas e inventario con Microsoft SQL Server.

Todos los nombres, documentos, RUC, teléfonos y correos de los datos de prueba son ficticios. El dominio `.test` se usa para los correos de ejemplo. No se incluyen credenciales reales ni se debe agregar ninguna al repositorio.

## Estructura

```text
proyectoBD/
|-- README.md
|-- .gitignore
|-- database/
|   |-- 01_Crear_Base_Datos.sql
|   |-- 02_Crear_Tablas.sql
|   |-- 03_Crear_Relaciones.sql
|   |-- 04_Insertar_Datos.sql
|   |-- 05_Crear_Funciones.sql
|   |-- 06_Crear_Vistas.sql
|   `-- 07_Crear_Procedimientos.sql
|-- scripts/
|   |-- 05_Consultas_Analisis.sql
|   `-- 09_Pruebas_Sistema.sql
|-- diagrams/
|   |-- DER_Etapa_2.mmd
|   `-- DER_Etapa_2.png
|-- documentation/
|   |-- Etapa_1_Nexo_Andino.docx
|   |-- Etapa_2_Modelo_Datos.docx
|   |-- Etapa_3_Creacion_SQL.docx
|   |-- Etapa_4_Datos_Prueba.docx
|   |-- Etapa_5_Consultas_SQL.docx
|   |-- Etapa_6_Vistas_Funciones_Procedimientos.docx
|   |-- Etapa_7_Conexion_Dos_Computadoras.docx
|   |-- Etapa_8_GitHub_Backup_Restore.docx
|   |-- Etapa_9_Pruebas_Sistema.docx
|   `-- Etapa_10_Guion_Exposicion.docx
`-- backups/
    `-- README.md
```

## Requisitos

- Microsoft SQL Server Database Engine.
- SQL Server Management Studio (SSMS).
- SQL Server 2016 SP1 o posterior para `CREATE OR ALTER`.
- Permisos para crear la base de datos y los objetos.

## Instalación y ejecución en SSMS

Conéctate a la instancia de SQL Server y ejecuta estos archivos en orden:

1. `database\01_Crear_Base_Datos.sql`
2. `database\02_Crear_Tablas.sql`
3. `database\03_Crear_Relaciones.sql`
4. `database\04_Insertar_Datos.sql`
5. `database\05_Crear_Funciones.sql`
6. `database\06_Crear_Vistas.sql`
7. `database\07_Crear_Procedimientos.sql`
8. `scripts\05_Consultas_Analisis.sql`
9. `scripts\09_Pruebas_Sistema.sql`

Abre cada archivo en SSMS y ejecútalo con **F5**. Ejecuta el script 02 y el 04 solo una vez sobre las tablas vacías. Los scripts 05 a 07 usan `CREATE OR ALTER` y pueden ejecutarse de nuevo. El script de consultas es de solo lectura.

El script 09 comprueba la estructura, los datos de muestra, la integridad y los reportes. Ejecútalo después de crear todos los objetos y cargar los datos; no inserta filas permanentes.

La guía de exposición está en `documentation\Etapa_10_Guion_Exposicion.docx`. Incluye el guion, consultas de demostración y 15 preguntas con respuestas. La conexión entre dos computadoras debe marcarse como pendiente hasta probarla desde PC 2 en una red autorizada.

## GitHub

GitHub almacena los archivos fuente, la documentación y el historial de cambios; no aloja una instancia de SQL Server ni sustituye un respaldo. Antes de publicar, revisa `git status` y confirma que no se agregaron contraseñas, archivos de configuración locales, direcciones IP privadas ni archivos `.bak`.

Los archivos `.bak`, `.trn`, `.mdf` y `.ldf` están excluidos en `.gitignore`. Guarda los respaldos en un medio autorizado y separado del repositorio. Revisa `backups\README.md` para los pasos de respaldo y restauración.

Ejemplo para preparar un repositorio local y revisar qué se incluirá:

```powershell
git init
git add README.md .gitignore database scripts diagrams documentation backups/README.md
git status
```

Inspecciona la lista antes de crear un commit. En GitHub, crea un repositorio vacío (sin README, `.gitignore` ni licencia inicial, porque ya existen en el proyecto). Después de crear el commit local, enlaza el remoto y publica la rama:

```powershell
git branch -M main
git remote add origin https://github.com/<usuario>/<repositorio>.git
git push -u origin main
```

Reemplaza los marcadores por el repositorio propio. Autentícate mediante el flujo oficial de GitHub o Git Credential Manager; no pongas contraseñas ni tokens en la URL. Sigue también las políticas del curso.

## Red y acceso remoto

La conexión remota entre dos computadoras requiere autorización, TCP/IP, un puerto permitido y una regla de firewall limitada a la IP cliente. No expongas SQL Server a Internet. La guía `documentation\Etapa_7_Conexion_Dos_Computadoras.docx` incluye pasos separados para configurar y probar Laptop 1 (servidor) y Laptop 2 (cliente), además de verificaciones con TI, errores comunes y limpieza posterior. La conexión sigue pendiente hasta probarla en la red universitaria autorizada.
