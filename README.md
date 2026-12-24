# RetailPro – Proyecto de Data Analytics

## Descripción del proyecto

Este repositorio forma parte de un proyecto de formación en Data Analytics, cuyo objetivo final es desarrollar un Dashboard de Inteligencia de Negocios (Business Intelligence) para analizar el desempeño comercial de una empresa del sector retail de tecnología.

El proyecto contempla distintas etapas de trabajo con bases de datos, consultas SQL y herramientas de visualización, con el propósito de transformar datos en información útil para la toma de decisiones.

## Objetivo

Construir y preparar una base de datos relacional que permita almacenar y organizar información comercial de manera estructurada, asegurando la integridad y consistencia de los datos para su posterior análisis.

## Tecnologías utilizadas

- **SQL Server:** motor de base de datos.
- **SQL Server Management Studio (SSMS):** entorno utilizado para desarrollar y ejecutar los scripts SQL.
- **GitHub:** plataforma utilizada para almacenar y documentar el proyecto.

## Estructura de la base de datos

Para esta etapa se implementó la base de datos `Ventas_Tech_DB`, compuesta por cuatro tablas relacionadas:

| Tabla | Descripción |
| `categorias` | Almacena las categorías de los productos. |
| `clientes` | Contiene la información de los clientes. |
| `productos` | Registra los productos, sus precios, stock y categorías. |
| `ventas` | Almacena las operaciones de venta realizadas. |

El modelo utiliza claves primarias (PK) y claves foráneas (FK) para establecer las relaciones entre las tablas y mantener la integridad referencial.

## Contenido del repositorio

- `ventas_tech_db.sql`: script SQL para eliminar, crear y cargar las cuatro tablas, además de realizar consultas de validación.

## Ejecución del script

1. Abrir SQL Server Management Studio (SSMS).
2. Crear y seleccionar la base de datos `Ventas_Tech_DB`.
3. Abrir el archivo `ventas_tech_db.sql`.
4. Ejecutar el script completo.
5. Verificar la carga de datos mediante las consultas de validación incluidas al final del archivo.

## Validaciones

Se verificó la correcta creación y carga de las cuatro tablas mediante consultas `SELECT`, obteniendo los siguientes resultados:

- Categorías: 4 registros.
- Clientes: 5 registros.
- Productos: 6 registros.
- Ventas: 10 registros.

También se comprobó que el script puede ejecutarse de manera repetida sin generar errores, mediante la eliminación y recreación de las tablas.

---

**Proyecto desarrollado como parte de una formación en Data Analytics.**
