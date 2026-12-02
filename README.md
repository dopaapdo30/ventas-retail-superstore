# Análisis de Ventas Retail — Superstore (End-to-End)

Proyecto integral de análisis de datos comerciales sobre el dataset **Superstore**. Cubre el flujo completo de trabajo de un Analista de Datos: limpieza y transformación en Python, modelado relacional y carga ETL en PostgreSQL, consultas SQL avanzadas de negocio y visualización ejecutiva en **Power BI** y **Excel**.

## Stack Tecnológico
* **Python (Pandas, SQLAlchemy):** Limpieza de datos, manejo de fechas/nulos y carga automatizada (ETL).
* **PostgreSQL & DBeaver:** Modelado relacional normalizado (`customers`, `orders`, `products`, `order_details`) y consultas SQL analíticas (JOINs, CTEs, Window Functions).
* **Power BI Desktop (DAX):** Modelo estrella/copo de nieve, medidas DAX (`Ventas Totales`, `Total Pedidos`, `Ticket Promedio`) y tablero interactivo.
* **Microsoft Excel:** Conexión a datos, KPIs y dashboard dinámico con segmentación por cliente.

## Hallazgos Clave del Negocio
* **Volumen total:** **$2,261,536.97** en ventas acumuladas (~5,000 pedidos únicos) con un **ticket promedio de $459.48**.
* **Crecimiento sostenido:** Evolución positiva año tras año entre **2015 y 2018**.
* **Liderazgo regional:** **West** encabeza la facturación (**$710,219.77**), seguido por **East** (**$669,518.85**), **Central** (**$492,646.90**) y **South** (**$389,151.45**).
* **Categorías y productos estrella:** Las subcategorías líderes en ingresos son **Phones** y **Chairs**. El producto #1 en ventas totales es *Canon imageCLASS 2200 Advanced Copier* (**$61,599.83**, categoría *Technology*).
* **Clientes VIP:** El Top 5 concentra **$88,281.83**, liderado por *Sean Miller* (**$25,043.07**).

## Dashboards

### Power BI
![Dashboard Power BI](images/dashboard_powerbi.png)

### Excel
![Dashboard Excel](images/dashboard_excel.png)

## Estructura del Proyecto
```text
ventas-retail-superstore/
├── data/
│   ├── raw/                  # Dataset original (train.csv)
│   └── clean/                # Dataset limpio (train_clean.csv)
├── notebooks/
│   ├── 01_limpieza.ipynb     # Limpieza y transformación con Pandas
│   └── 02_carga_bd.ipynb     # Pipeline ETL hacia PostgreSQL
├── sql/
│   ├── 01_crear_tablas.sql       # DDL del modelo relacional
│   └── 02_consultas_negocio.sql  # 10 consultas analíticas (CTEs y Window Functions)
├── excel/
│   └── 01_dashboard_superstore.xlsx
├── powerbi/
│   └── 01_dashboard_superstore.pbix
└── images/                   # Capturas de los dashboards