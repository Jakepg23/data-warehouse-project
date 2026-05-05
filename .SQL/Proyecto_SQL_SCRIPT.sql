CREATE DATABASE DW_Empresarial;
GO
USE DW_Empresarial;
GO

CREATE SCHEMA stg;
GO


CREATE TABLE stg.stg_clientes (
    customer_id VARCHAR(50),
    customer_name VARCHAR(100),
    segment VARCHAR(50)
);


CREATE TABLE stg.stg_productos (
    product_id VARCHAR(50),
    product_name VARCHAR(150),
    category VARCHAR(50),
    subcategory VARCHAR(50)
);

CREATE TABLE stg.stg_regiones (
    country VARCHAR(50),
    city VARCHAR(50),
    state VARCHAR(50),
    region VARCHAR(50)
);

CREATE TABLE stg.stg_tiempo (
    order_date DATE,
    ship_date DATE
);


CREATE TABLE stg.stg_ventas (
    order_id VARCHAR(50),
    order_date DATE,

    customer_id VARCHAR(50),
    product_id VARCHAR(50),

    sales DECIMAL(10,2),
    quantity INT,
    discount DECIMAL(5,2)
);

CREATE TABLE stg.stg_finanzas (
    fecha DATE,
    region VARCHAR(50),
    proveedor VARCHAR(100),
    ingresos DECIMAL(10,2),
    costos DECIMAL(10,2)
);



---////////////////////////////////////////////////////TABLAS DIMENSION/////////////////////////////////////////////////////////////////////////////////////////////

CREATE TABLE Dim_Tiempo (
    id_tiempo INT IDENTITY(1,1) PRIMARY KEY,
    fecha DATE,
    anio INT,
    mes INT,
    nombre_mes VARCHAR(20),
    trimestre INT
);


CREATE TABLE Dim_Cliente (
    id_cliente INT IDENTITY(1,1) PRIMARY KEY,
    nombre_cliente VARCHAR(100),
    segmento VARCHAR(50)
);


CREATE TABLE Dim_Producto (
    id_producto INT IDENTITY(1,1) PRIMARY KEY,
    nombre_producto VARCHAR(150),
    categoria VARCHAR(50),
    subcategoria VARCHAR(50)
);


CREATE TABLE Dim_Region (
    id_region INT IDENTITY(1,1) PRIMARY KEY,
    pais VARCHAR(50),
    ciudad VARCHAR(50),
    region VARCHAR(50)
);


CREATE TABLE Dim_Proveedor (
    id_proveedor INT IDENTITY(1,1) PRIMARY KEY,
    nombre_proveedor VARCHAR(100)
);

--////////////////////////////////////////////////////TABLAS FACT/////////////////////////////////////////////////////////////////////////////////////////////

CREATE TABLE Fact_Ventas (
    id_venta INT IDENTITY(1,1) PRIMARY KEY,

    id_tiempo INT,
    id_cliente INT,
    id_producto INT,
    id_region INT,

    cantidad INT,
    ventas DECIMAL(10,2),
    descuento DECIMAL(10,2),

    FOREIGN KEY (id_tiempo) REFERENCES Dim_Tiempo(id_tiempo),
    FOREIGN KEY (id_cliente) REFERENCES Dim_Cliente(id_cliente),
    FOREIGN KEY (id_producto) REFERENCES Dim_Producto(id_producto),
    FOREIGN KEY (id_region) REFERENCES Dim_Region(id_region)
);

CREATE TABLE Fact_Finanzas (
    id_finanza INT IDENTITY(1,1) PRIMARY KEY,

    id_tiempo INT,
    id_region INT,
    id_proveedor INT,

    ingresos DECIMAL(10,2),
    costos DECIMAL(10,2),
    utilidad DECIMAL(10,2),

    FOREIGN KEY (id_tiempo) REFERENCES Dim_Tiempo(id_tiempo),
    FOREIGN KEY (id_region) REFERENCES Dim_Region(id_region),
    FOREIGN KEY (id_proveedor) REFERENCES Dim_Proveedor(id_proveedor)
);
-------------ULTIMO AVANCE---- METADATOS ----

CREATE TABLE Metadata_ETL (
    id INT IDENTITY(1,1) PRIMARY KEY,
    proceso VARCHAR(100),
    tabla_destino VARCHAR(100),
    fecha_carga DATETIME DEFAULT GETDATE(),
    fuente VARCHAR(100),
    registros_procesados INT,
    estado VARCHAR(50)
);


---MUESTRA DE DATOS--

SELECT * FROM stg.stg_clientes;
SELECT * FROM stg.stg_productos;
SELECT * FROM stg.stg_regiones;
SELECT * FROM stg.stg_tiempo;
SELECT * FROM stg.stg_ventas;
SELECT * FROM Dim_Tiempo;
SELECT * FROM Dim_Cliente;
SELECT * FROM Dim_Producto;
SELECT * FROM Dim_Region;
SELECT * FROM Dim_Proveedor;
SELECT * FROM Fact_Ventas;
SELECT * FROM Metadata_ETL;
SELECT * FROM  Fact_Finanzas;

DELETE FROM Metadata_ETL; 