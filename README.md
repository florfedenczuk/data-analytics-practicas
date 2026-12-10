# RetailPro / Ventas_Tech_DB — Proyecto de Análisis de Datos

Análisis integral de ventas y **concentración comercial en clientes y territorios** para RetailPro, desarrollado con **SQL Server (T-SQL)**, **Power Query**, **Power BI** y **DAX**.

## Estructura del repositorio
- `ventas_tech_db.sql`: creación de la base `Ventas_Tech_DB` (tablas `categorias`, `clientes`, `productos`, `ventas`) y carga de registros iniciales de prueba.
- `m4_consultas_negocio.sql`: consultas de resumen mensual, ranking de productos, clientes recurrentes y comparación contra el promedio.
- `m5_consultas_joins.sql`: vista base con `INNER JOIN`, detección de clientes/productos sin ventas (`LEFT JOIN`) y consolidado por período (`UNION ALL`).
- `Preentrega_6_ETL.pbix`: limpieza y transformación ETL en Power Query.
- `Baigorria_Florencia_Checkpoint2.pbix`: modelo estrella (`1:N`), tabla calendario `Dim_Fechas` y medidas core en `_Medidas`.

## Cómo ejecutar los scripts SQL
1. Abrir SQL Server Management Studio (SSMS) o Azure Data Studio.
2. Ejecutar primero `ventas_tech_db.sql` para crear `Ventas_Tech_DB` y cargar los datos.
3. Correr luego `m4_consultas_negocio.sql` y `m5_consultas_joins.sql` en orden.
