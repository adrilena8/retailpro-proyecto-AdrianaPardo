# RetailPro – Proyecto de Data Analytics

## Descripción del proyecto

Este repositorio contiene el desarrollo progresivo del proyecto integrador RetailPro, realizado en el marco del curso de Data Analytics.

El objetivo es construir un sistema de análisis de datos que permita estudiar el desempeño comercial de una empresa distribuidora de tecnología, desde la creación y estructuración de una base de datos hasta la extracción de métricas de negocio y su posterior visualización.

El repositorio funciona como un registro histórico de las entregas realizadas durante el curso. Cada sección documenta los objetivos, las herramientas utilizadas y los principales resultados obtenidos en cada etapa.

## Tecnologías utilizadas

- **SQL Server:** motor de base de datos.
- **SQL Server Management Studio (SSMS):** entorno utilizado para desarrollar y ejecutar los scripts SQL.
- **SQL:** lenguaje utilizado para la creación, gestión y consulta de bases de datos relacionales.
- **GitHub:** plataforma utilizada para almacenar, organizar y documentar el proyecto.

---

## Pre-entrega 5 – Módulo 5: Consultas SQL con JOIN y UNION

**Objetivo:** Ampliar las consultas de negocio mediante la combinación de tablas relacionadas y la consolidación de resultados, utilizando diferentes tipos de JOIN y UNION para obtener información relevante para distintas áreas de la empresa.

**Desarrollo realizado:**

Se desarrollaron cuatro consultas SQL sobre la base de datos `Ventas_Tech_DB`, utilizando las tablas `ventas`, `clientes`, `productos` y `categorias`.

**Consultas implementadas:**

1. **Vista general de ventas (INNER JOIN):** integración de las tablas de ventas, clientes, productos y categorías para obtener una vista consolidada de las operaciones comerciales. Se incluyeron datos como fecha de venta, identificación y nombre del cliente, ciudad, producto, categoría, cantidad, precio unitario y total de venta.

2. **Clientes sin ventas (LEFT JOIN):** identificación de clientes registrados que todavía no realizaron compras, mediante la combinación de las tablas `clientes` y `ventas` y el filtrado de valores NULL. Se identificaron 2 clientes sin compras registradas: Julián Ortiz y Sofía Paz. Este resultado permite detectar oportunidades de contacto y captación para el área de CRM.

3. **Productos sin ventas (LEFT JOIN):** identificación de productos del catálogo que no registran ventas. Se detectó 1 producto sin ventas: Webcam HD, perteneciente a la categoría Accesorios, con un precio de $65. Esta información permite al área de Producto evaluar su demanda y posibles acciones comerciales.

4. **Consolidado por período (UNION ALL):** combinación de dos consultas sobre la tabla de ventas, separadas por período, mediante UNION ALL. Se creó una columna de origen utilizando valores literales y se agruparon los resultados para comparar los importes de venta de cada período.

**Principales hallazgos:**

- Se obtuvieron 10 registros de ventas con información descriptiva de clientes, productos y categorías.
- Se identificaron 2 clientes que todavía no realizaron compras, lo que representa una oportunidad de acción para el área de CRM.
- Se detectó 1 producto sin ventas registradas, que puede ser evaluado por el área de Producto.
- El primer período (del 5 al 9 de marzo de 2024) registró ventas por $3.230, mientras que el segundo período (del 10 al 15 de marzo de 2024) alcanzó $3.214. El primer período presentó un importe de ventas $16 superior.

**Herramientas y conceptos aplicados:**

SQL Server Management Studio (SSMS), SELECT, alias, INNER JOIN, LEFT JOIN, condiciones ON, IS NULL, UNION ALL, subconsultas, funciones de agregación (SUM), GROUP BY y columnas calculadas.

---

## Pre-entrega 4 – Módulo 4: Consultas SQL de negocio

**Objetivo:** Desarrollar consultas SQL orientadas a responder preguntas de negocio mediante la extracción, agrupación y análisis de información almacenada en `Ventas_Tech_DB`.

**Archivo:** `m4_consultas_negocio.sql`

**Desarrollo realizado:**

Se desarrollaron cuatro consultas de negocio sobre la tabla `ventas`, utilizando funciones de agregación y herramientas de análisis de SQL.

**Consultas implementadas:**

1. **Resumen ejecutivo mensual:** cálculo de la facturación total, cantidad de pedidos y ticket promedio, agrupados por mes.
2. **Ranking de productos:** identificación de los cinco productos con mayor facturación, incluyendo las unidades vendidas y el importe total generado por cada uno.
3. **Clientes recurrentes:** identificación de los clientes que realizaron más de una compra, junto con la cantidad de pedidos y el importe total gastado.
4. **Comparación de facturación por producto:** clasificación de los productos según si su facturación se encuentra por encima o por debajo del promedio general de facturación por producto.

**Principales hallazgos:**

- El producto 1 fue el principal generador de ingresos, con una facturación de $3.600, equivalente al 55,9% del total.
- El 100% de los clientes registrados en las ventas analizadas realizó más de una compra.
- Los productos 1 y 3 concentraron el 76,8% de la facturación total, evidenciando una distribución desigual de los ingresos entre los productos.

**Herramientas y conceptos aplicados:**

SQL Server Management Studio (SSMS), SELECT, alias, funciones de agregación (SUM, COUNT, AVG), GROUP BY, HAVING, ORDER BY, TOP, MONTH(), CASE WHEN, WITH (CTE) y subconsultas.

---

## Pre-entrega 3 – Módulo 3: Script SQL para esquema normalizado y datos iniciales

**Objetivo:** Construir una base de datos relacional en SQL Server que permita almacenar y organizar la información de ventas, clientes y productos de la empresa.

**Archivo:** `ventas_tech_db.sql`

**Desarrollo realizado:**

- Creación de la base de datos `Ventas_Tech_DB`.
- Diseño y creación de cuatro tablas: `categorias`, `clientes`, `productos` y `ventas`.
- Definición de claves primarias (Primary Keys) para identificar de manera única los registros de cada tabla.
- Definición de claves foráneas (Foreign Keys) para establecer las relaciones entre las tablas y mantener la integridad referencial.
- Selección de tipos de datos adecuados para cada columna, incluyendo INT, VARCHAR, DATE y DECIMAL(10,2).
- Carga de datos mediante sentencias INSERT INTO.
- Implementación de validaciones para comprobar la correcta creación de las tablas y la carga de los registros.

**Validaciones realizadas:**

- Ejecución completa del script sin errores.
- Comprobación de la cantidad de registros de cada tabla.
- Verificación de las claves primarias y foráneas.
- Ejecución repetida del script para comprobar que pudiera correrse nuevamente sin errores.

**Herramientas y conceptos aplicados:**

SQL Server Management Studio (SSMS), SQL, DDL, DML, CREATE DATABASE, CREATE TABLE, DROP TABLE, INSERT INTO, Primary Keys, Foreign Keys, tipos de datos e integridad referencial.

---

**Proyecto desarrollado como parte de una formación en Data Analytics.**
