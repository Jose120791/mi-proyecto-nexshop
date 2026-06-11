-- ============================================================
-- NexShop Group S.A. -- Base de Datos
-- Fase 4: Schema (CREATE TABLE)
-- Motor: MySQL 8 / XAMPP + phpMyAdmin
-- Autor: Erik Mora
-- ============================================================

-- Crear la base de datos y seleccionarla
CREATE DATABASE IF NOT EXISTS nexshop
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_spanish_ci;

USE nexshop;

-- ============================================================
-- 1. SEDES
-- (se crea antes que Empleados porque Empleados la referencia)
-- ============================================================
CREATE TABLE Sedes (
    ID_Sede     INT          NOT NULL AUTO_INCREMENT,
    Nombre      VARCHAR(100) NOT NULL,
    Tipo        VARCHAR(30)  NOT NULL
                    COMMENT 'tienda | almacen_central',
    Ciudad      VARCHAR(80)  NOT NULL,
    Direccion   VARCHAR(200),
    PRIMARY KEY (ID_Sede),
    CHECK (Tipo IN ('tienda', 'almacen_central'))
);

-- ============================================================
-- 2. EMPLEADOS
-- ============================================================
CREATE TABLE Empleados (
    ID_Empleado      INT          NOT NULL AUTO_INCREMENT,
    ID_Sede          INT          NOT NULL,
    Nombre           VARCHAR(60)  NOT NULL,
    Apellidos        VARCHAR(100) NOT NULL,
    DNI              VARCHAR(15)  NOT NULL,
    Email_Corp       VARCHAR(120) NOT NULL,
    Fec_Incorporacion DATE        NOT NULL,
    PRIMARY KEY (ID_Empleado),
    UNIQUE KEY uq_dni        (DNI),
    UNIQUE KEY uq_email_corp (Email_Corp),
    CONSTRAINT fk_emp_sede
        FOREIGN KEY (ID_Sede) REFERENCES Sedes(ID_Sede)
);

-- ============================================================
-- 3. CLIENTES
-- ============================================================
CREATE TABLE Clientes (
    ID_Cliente      INT          NOT NULL AUTO_INCREMENT,
    Nombre          VARCHAR(60)  NOT NULL,
    Apellidos       VARCHAR(100) NOT NULL,
    Email           VARCHAR(120) NOT NULL,
    Contrasena      VARCHAR(255) NOT NULL,
    Fec_Nacimiento  DATE,
    PRIMARY KEY (ID_Cliente),
    UNIQUE KEY uq_email_cliente (Email)
);

-- ============================================================
-- 4. DIRECCIONES
-- ============================================================
CREATE TABLE Direcciones (
    ID_Direccion  INT          NOT NULL AUTO_INCREMENT,
    ID_Cliente    INT          NOT NULL,
    Tipo          VARCHAR(30)  NOT NULL
                      COMMENT 'domicilio | trabajo | otra',
    Calle         VARCHAR(150) NOT NULL,
    Numero        VARCHAR(10)  NOT NULL,
    Piso          VARCHAR(10),
    Codigo_Postal VARCHAR(10)  NOT NULL,
    Ciudad        VARCHAR(80)  NOT NULL,
    Pais          VARCHAR(60)  NOT NULL DEFAULT 'España',
    PRIMARY KEY (ID_Direccion),
    CONSTRAINT fk_dir_cliente
        FOREIGN KEY (ID_Cliente) REFERENCES Clientes(ID_Cliente)
);

-- ============================================================
-- 5. CATEGORIAS
-- ============================================================
CREATE TABLE Categorias (
    ID_Categoria  INT         NOT NULL AUTO_INCREMENT,
    Nombre        VARCHAR(80) NOT NULL,
    Descripcion   TEXT,
    PRIMARY KEY (ID_Categoria),
    UNIQUE KEY uq_cat_nombre (Nombre)
);

-- ============================================================
-- 6. SUBCATEGORIAS
-- ============================================================
CREATE TABLE Subcategorias (
    ID_Subcat    INT         NOT NULL AUTO_INCREMENT,
    ID_Categoria INT         NOT NULL,
    Nombre       VARCHAR(80) NOT NULL,
    PRIMARY KEY (ID_Subcat),
    CONSTRAINT fk_subcat_cat
        FOREIGN KEY (ID_Categoria) REFERENCES Categorias(ID_Categoria)
);

-- ============================================================
-- 7. PRODUCTOS
-- ============================================================
CREATE TABLE Productos (
    ID_Producto  INT            NOT NULL AUTO_INCREMENT,
    ID_Subcat    INT            NOT NULL,
    Nombre       VARCHAR(150)   NOT NULL,
    PVP          DECIMAL(10,2)  NOT NULL,
    Descripcion  TEXT,
    PRIMARY KEY (ID_Producto),
    CHECK (PVP >= 0),
    CONSTRAINT fk_prod_subcat
        FOREIGN KEY (ID_Subcat) REFERENCES Subcategorias(ID_Subcat)
);

-- ============================================================
-- 8. HISTORIAL DE PRECIOS
-- ============================================================
CREATE TABLE Historial_Precios (
    ID_HistPrecio INT           NOT NULL AUTO_INCREMENT,
    ID_Producto   INT           NOT NULL,
    Precio        DECIMAL(10,2) NOT NULL,
    Fec_Inicio    DATE          NOT NULL,
    Fec_Fin       DATE
                      COMMENT 'NULL si es el precio vigente',
    PRIMARY KEY (ID_HistPrecio),
    CONSTRAINT fk_histprecio_prod
        FOREIGN KEY (ID_Producto) REFERENCES Productos(ID_Producto)
);

-- ============================================================
-- 9. PROMOCIONES
-- ============================================================
CREATE TABLE Promociones (
    ID_Promo      INT           NOT NULL AUTO_INCREMENT,
    Nombre        VARCHAR(120)  NOT NULL,
    Descuento_Pct DECIMAL(5,2)  NOT NULL,
    Fec_Inicio    DATE          NOT NULL,
    Fec_Fin       DATE          NOT NULL,
    PRIMARY KEY (ID_Promo),
    CHECK (Descuento_Pct > 0 AND Descuento_Pct <= 100)
);

-- ============================================================
-- 10. PROMO_PRODUCTO  (N:M Promociones <-> Productos)
-- ============================================================
CREATE TABLE Promo_Producto (
    ID_Promo    INT NOT NULL,
    ID_Producto INT NOT NULL,
    PRIMARY KEY (ID_Promo, ID_Producto),
    CONSTRAINT fk_pp_promo
        FOREIGN KEY (ID_Promo)    REFERENCES Promociones(ID_Promo),
    CONSTRAINT fk_pp_prod
        FOREIGN KEY (ID_Producto) REFERENCES Productos(ID_Producto)
);

-- ============================================================
-- 11. PROVEEDORES
-- ============================================================
CREATE TABLE Proveedores (
    ID_Proveedor INT          NOT NULL AUTO_INCREMENT,
    Nombre       VARCHAR(120) NOT NULL,
    Telefono     VARCHAR(20),
    Email        VARCHAR(120),
    ID_Emp_Resp  INT
                     COMMENT 'Empleado de NexShop responsable de la relación',
    PRIMARY KEY (ID_Proveedor),
    CONSTRAINT fk_prov_emp
        FOREIGN KEY (ID_Emp_Resp) REFERENCES Empleados(ID_Empleado)
);

-- ============================================================
-- 12. SUMINISTRO_HISTORICO  (N:M Proveedores <-> Productos)
-- ============================================================
CREATE TABLE Suministro_Historico (
    ID_Sum         INT           NOT NULL AUTO_INCREMENT,
    ID_Proveedor   INT           NOT NULL,
    ID_Producto    INT           NOT NULL,
    Precio_Coste   DECIMAL(10,2) NOT NULL,
    Plazo_Entrega  INT           NOT NULL
                       COMMENT 'días',
    Fecha          DATE          NOT NULL,
    PRIMARY KEY (ID_Sum),
    CONSTRAINT fk_sum_prov
        FOREIGN KEY (ID_Proveedor) REFERENCES Proveedores(ID_Proveedor),
    CONSTRAINT fk_sum_prod
        FOREIGN KEY (ID_Producto)  REFERENCES Productos(ID_Producto)
);

-- ============================================================
-- 13. PEDIDOS ONLINE
-- ============================================================
CREATE TABLE Pedidos_Online (
    ID_Pedido      INT           NOT NULL AUTO_INCREMENT,
    ID_Cliente     INT           NOT NULL,
    ID_Dir_Entrega INT           NOT NULL,
    Fecha          DATETIME      NOT NULL,
    Estado         VARCHAR(30)   NOT NULL DEFAULT 'pendiente',
    Descuento_Pts  DECIMAL(8,2)
                       COMMENT 'Euros descontados por puntos canjeados',
    PRIMARY KEY (ID_Pedido),
    CHECK (Estado IN ('pendiente','enviado','entregado','cancelado')),
    CONSTRAINT fk_ped_cliente
        FOREIGN KEY (ID_Cliente)     REFERENCES Clientes(ID_Cliente),
    CONSTRAINT fk_ped_dir
        FOREIGN KEY (ID_Dir_Entrega) REFERENCES Direcciones(ID_Direccion)
);

-- ============================================================
-- 14. LINEAS_PEDIDO_ONLINE  (N:M Pedidos <-> Productos)
-- ============================================================
CREATE TABLE Lineas_Pedido_Online (
    ID_LP        INT           NOT NULL AUTO_INCREMENT,
    ID_Pedido    INT           NOT NULL,
    ID_Producto  INT           NOT NULL,
    Cantidad     INT           NOT NULL,
    Precio_Unit  DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (ID_LP),
    CHECK (Cantidad > 0),
    CONSTRAINT fk_lp_pedido
        FOREIGN KEY (ID_Pedido)   REFERENCES Pedidos_Online(ID_Pedido),
    CONSTRAINT fk_lp_prod
        FOREIGN KEY (ID_Producto) REFERENCES Productos(ID_Producto)
);

-- ============================================================
-- 15. ENVIOS
-- ============================================================
CREATE TABLE Envios (
    ID_Envio         INT         NOT NULL AUTO_INCREMENT,
    ID_Pedido        INT         NOT NULL,
    ID_Sede_Almacen  INT         NOT NULL,
    Num_Seguimiento  VARCHAR(60),
    Transportista    VARCHAR(80),
    Fec_Est_Entrega  DATE,
    PRIMARY KEY (ID_Envio),
    CONSTRAINT fk_env_pedido
        FOREIGN KEY (ID_Pedido)       REFERENCES Pedidos_Online(ID_Pedido),
    CONSTRAINT fk_env_sede
        FOREIGN KEY (ID_Sede_Almacen) REFERENCES Sedes(ID_Sede)
);

-- ============================================================
-- 16. TICKETS DE INCIDENCIA
-- ============================================================
CREATE TABLE Tickets_Incidencia (
    ID_Ticket       INT      NOT NULL AUTO_INCREMENT,
    ID_Cliente      INT      NOT NULL,
    ID_Agente       INT      NOT NULL,
    ID_Pedido       INT,
    Asunto          VARCHAR(200) NOT NULL,
    Descripcion     TEXT         NOT NULL,
    Estado          VARCHAR(20)  NOT NULL DEFAULT 'abierto',
    Fec_Apertura    DATETIME     NOT NULL,
    Fec_Cierre      DATETIME,
    Nota_Resolucion TEXT,
    PRIMARY KEY (ID_Ticket),
    CHECK (Estado IN ('abierto','en_gestion','resuelto')),
    CONSTRAINT fk_tick_cliente
        FOREIGN KEY (ID_Cliente) REFERENCES Clientes(ID_Cliente),
    CONSTRAINT fk_tick_agente
        FOREIGN KEY (ID_Agente)  REFERENCES Empleados(ID_Empleado),
    CONSTRAINT fk_tick_pedido
        FOREIGN KEY (ID_Pedido)  REFERENCES Pedidos_Online(ID_Pedido)
);

-- ============================================================
-- 17. VENTAS PRESENCIALES
-- ============================================================
CREATE TABLE Ventas_Presenciales (
    ID_Venta    INT      NOT NULL AUTO_INCREMENT,
    ID_Sede     INT      NOT NULL,
    ID_Empleado INT      NOT NULL,
    ID_Cliente  INT,
    Fecha       DATETIME NOT NULL,
    PRIMARY KEY (ID_Venta),
    CONSTRAINT fk_vp_sede
        FOREIGN KEY (ID_Sede)     REFERENCES Sedes(ID_Sede),
    CONSTRAINT fk_vp_emp
        FOREIGN KEY (ID_Empleado) REFERENCES Empleados(ID_Empleado),
    CONSTRAINT fk_vp_cliente
        FOREIGN KEY (ID_Cliente)  REFERENCES Clientes(ID_Cliente)
);

-- ============================================================
-- 18. LINEAS_VENTA  (N:M Ventas_Presenciales <-> Productos)
-- ============================================================
CREATE TABLE Lineas_Venta (
    ID_LV        INT           NOT NULL AUTO_INCREMENT,
    ID_Venta     INT           NOT NULL,
    ID_Producto  INT           NOT NULL,
    Cantidad     INT           NOT NULL,
    Precio_Unit  DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (ID_LV),
    CHECK (Cantidad > 0),
    CONSTRAINT fk_lv_venta
        FOREIGN KEY (ID_Venta)    REFERENCES Ventas_Presenciales(ID_Venta),
    CONSTRAINT fk_lv_prod
        FOREIGN KEY (ID_Producto) REFERENCES Productos(ID_Producto)
);

-- ============================================================
-- 19. DEVOLUCIONES PRESENCIALES
-- ============================================================
CREATE TABLE Devoluciones_Pres (
    ID_Devolucion INT      NOT NULL AUTO_INCREMENT,
    ID_Venta      INT      NOT NULL,
    ID_Empleado   INT      NOT NULL,
    Fecha         DATETIME NOT NULL,
    Motivo        TEXT,
    PRIMARY KEY (ID_Devolucion),
    CONSTRAINT fk_dev_venta
        FOREIGN KEY (ID_Venta)    REFERENCES Ventas_Presenciales(ID_Venta),
    CONSTRAINT fk_dev_emp
        FOREIGN KEY (ID_Empleado) REFERENCES Empleados(ID_Empleado)
);

-- ============================================================
-- 20. STOCK POR UBICACION
-- ============================================================
CREATE TABLE Stock_Ubicacion (
    ID_Stock    INT NOT NULL AUTO_INCREMENT,
    ID_Sede     INT NOT NULL,
    ID_Producto INT NOT NULL,
    Cantidad    INT NOT NULL DEFAULT 0,
    PRIMARY KEY (ID_Stock),
    CHECK (Cantidad >= 0),
    UNIQUE KEY uq_stock_sede_prod (ID_Sede, ID_Producto),
    CONSTRAINT fk_stock_sede
        FOREIGN KEY (ID_Sede)     REFERENCES Sedes(ID_Sede),
    CONSTRAINT fk_stock_prod
        FOREIGN KEY (ID_Producto) REFERENCES Productos(ID_Producto)
);

-- ============================================================
-- 21. TRANSFERENCIAS DE STOCK
-- ============================================================
CREATE TABLE Transferencias_Stock (
    ID_Transfer    INT      NOT NULL AUTO_INCREMENT,
    ID_Sede_Origen INT      NOT NULL,
    ID_Sede_Destino INT     NOT NULL,
    ID_Producto    INT      NOT NULL,
    ID_Emp_Autor   INT      NOT NULL,
    Cantidad       INT      NOT NULL,
    Fecha          DATETIME NOT NULL,
    PRIMARY KEY (ID_Transfer),
    CHECK (Cantidad > 0),
    CONSTRAINT fk_tr_origen
        FOREIGN KEY (ID_Sede_Origen)  REFERENCES Sedes(ID_Sede),
    CONSTRAINT fk_tr_destino
        FOREIGN KEY (ID_Sede_Destino) REFERENCES Sedes(ID_Sede),
    CONSTRAINT fk_tr_prod
        FOREIGN KEY (ID_Producto)     REFERENCES Productos(ID_Producto),
    CONSTRAINT fk_tr_emp
        FOREIGN KEY (ID_Emp_Autor)    REFERENCES Empleados(ID_Empleado)
);

-- ============================================================
-- 22. VALORACIONES
-- ============================================================
CREATE TABLE Valoraciones (
    ID_Valoracion INT      NOT NULL AUTO_INCREMENT,
    ID_Cliente    INT      NOT NULL,
    ID_Producto   INT      NOT NULL,
    Puntuacion    TINYINT  NOT NULL,
    Comentario    TEXT,
    Verificada    TINYINT(1) NOT NULL DEFAULT 0
                      COMMENT '1 = compra confirmada, 0 = sin verificar',
    Fecha         DATETIME   NOT NULL,
    PRIMARY KEY (ID_Valoracion),
    CHECK (Puntuacion BETWEEN 1 AND 5),
    UNIQUE KEY uq_val_cliente_prod (ID_Cliente, ID_Producto),
    CONSTRAINT fk_val_cliente
        FOREIGN KEY (ID_Cliente)  REFERENCES Clientes(ID_Cliente),
    CONSTRAINT fk_val_prod
        FOREIGN KEY (ID_Producto) REFERENCES Productos(ID_Producto)
);

-- ============================================================
-- 23. PUNTOS DE FIDELIZACION
-- ============================================================
CREATE TABLE Puntos_Fidelizacion (
    ID_Movimiento INT      NOT NULL AUTO_INCREMENT,
    ID_Cliente    INT      NOT NULL,
    ID_Pedido     INT,
    Puntos        INT      NOT NULL
                      COMMENT 'Positivo = ganados, negativo = canjeados',
    Tipo          VARCHAR(20) NOT NULL,
    Fecha         DATETIME    NOT NULL,
    PRIMARY KEY (ID_Movimiento),
    CHECK (Tipo IN ('ganado','canjeado')),
    CONSTRAINT fk_pts_cliente
        FOREIGN KEY (ID_Cliente) REFERENCES Clientes(ID_Cliente),
    CONSTRAINT fk_pts_pedido
        FOREIGN KEY (ID_Pedido)  REFERENCES Pedidos_Online(ID_Pedido)
);
