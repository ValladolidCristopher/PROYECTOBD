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
|   |-- Exposicion_Nexo_Andino_SQL_Completo.pptx
|   |-- Guion_Oral_Exposicion_3_Personas_SQL_Completo.docx
|   |-- Informe_Final_APA7_Nexo_Andino_Integral.docx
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

La guía de exposición está en `documentation\Etapa_10_Guion_Exposicion.docx`. Incluye el guion, consultas de demostración y 15 preguntas con respuestas. La conexión entre las dos laptops se verificó desde el equipo cliente con consultas a la base del servidor.

La presentación para exponer está en `documentation\Exposicion_Nexo_Andino_SQL_Completo.pptx`. Incluye el contexto de la empresa, el problema y los objetivos, las nueve tablas, sus funciones, vistas, procedimientos, consultas SQL, resultados y conclusiones en la última diapositiva. El guion oral repartido entre tres personas, con tiempos aproximados y transiciones, está en `documentation\Guion_Oral_Exposicion_3_Personas_SQL_Completo.docx`.

El informe integral del proyecto en formato APA 7 está en `documentation\Informe_Final_APA7_Nexo_Andino_Integral.docx`. Incluye portada, índice y explicación del modelo, las nueve tablas, los objetos SQL, las consultas, las pruebas y la configuración prevista para la conexión. Completa los campos editables de estudiante, programa, universidad, asignatura y docente antes de entregarlo.

## GitHub

GitHub almacena los archivos fuente, la documentación y el historial de cambios; no aloja una instancia de SQL Server ni sustituye un respaldo. Antes de publicar, revisa `git status` y confirma que no se agregaron contraseñas, archivos de configuración locales, direcciones IP privadas ni archivos `.bak`.

Los archivos `.bak`, `.trn`, `.mdf` y `.ldf` están excluidos en `.gitignore`. Se generó un respaldo `.bak` y se verificó su restauración; conserva el archivo en un medio autorizado y separado del repositorio. Revisa `backups\README.md` para los pasos de respaldo y restauración.

Ejemplo para preparar un repositorio local y revisar qué se incluirá:

```powershell
git init
git add README.md .gitignore database scripts diagrams documentation backups/README.md
git status
```

El repositorio remoto configurado para este proyecto es `https://github.com/ValladolidCristopher/PROYECTOBD`. Para obtener una copia en cada laptop, abre esa dirección en GitHub y usa **Code > Download ZIP**, o ejecuta:

```powershell
git clone https://github.com/ValladolidCristopher/PROYECTOBD.git
```

Para publicar cambios desde una copia ya clonada, revisa `git status`, agrega solo los archivos del proyecto, crea el commit y ejecuta `git push origin main`. Autentícate mediante el flujo oficial de GitHub o Git Credential Manager; no pongas contraseñas ni tokens en la URL. Si el repositorio es privado, inicia sesión con una cuenta autorizada.

### Obtener el proyecto en las laptops

Abre el repositorio en GitHub desde cada laptop y selecciona **Code > Download ZIP**. Extrae el ZIP en una carpeta local; SSMS no ejecuta archivos desde el navegador de GitHub. Si Git está instalado, clona la dirección indicada arriba.

### Qué ejecutar en cada equipo

- **Laptop 1 (servidor):** ejecuta una sola vez `database\01_Crear_Base_Datos.sql` a `database\07_Crear_Procedimientos.sql`, en ese orden, desde SSMS conectado a la instancia local que alojará la base. Después ejecuta `scripts\09_Pruebas_Sistema.sql`. No vuelvas a ejecutar `02_Crear_Tablas.sql` ni `04_Insertar_Datos.sql` sobre una base ya preparada.
- **Laptop 2 (cliente):** conecta SSMS a Laptop 1 mediante `tcp:<IP>,<PUERTO>` y ejecuta `scripts\05_Consultas_Analisis.sql` para hacer consultas. No ejecutes desde el cliente los scripts `database\01` a `database\07`: alterarían la instancia remota. Tampoco ejecutes allí el script 09, que contiene pruebas de restricciones con permisos adicionales.

## Red y acceso remoto

La conexión remota entre dos computadoras requiere autorización, TCP/IP, un puerto permitido y una regla de firewall limitada a la IP cliente. No expongas SQL Server a Internet. La conexión de Laptop 2 a Laptop 1 se probó en la red utilizada para la exposición y se ejecutaron consultas remotas. La guía `documentation\Etapa_7_Conexion_Dos_Computadoras.docx` documenta la configuración, las comprobaciones y la resolución de errores. Si se usa otra red, se debe conservar la autorización y verificar sus reglas particulares antes de conectarse.
