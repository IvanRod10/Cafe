CREATE TABLE categoria
(
    id_categoria BIGINT NOT NULL,
    nombre       VARCHAR(255),
    CONSTRAINT pk_categoria PRIMARY KEY (id_categoria)
);

CREATE TABLE clientes
(
    id_clientes BIGINT NOT NULL,
    nombre      VARCHAR(255),
    correo      VARCHAR(255),
    direccion   VARCHAR(255),
    CONSTRAINT pk_clientes PRIMARY KEY (id_clientes)
);

CREATE TABLE pedido_producto
(
    cantidad     INTEGER,
    precio_venta DECIMAL,
    id_pedidos   BIGINT NOT NULL,
    id_productos BIGINT NOT NULL,
    CONSTRAINT pk_pedido_producto PRIMARY KEY (id_pedidos, id_productos)
);

CREATE TABLE pedidos
(
    id_pedidos  BIGINT NOT NULL,
    fecha       TIMESTAMP WITHOUT TIME ZONE,
    estado      VARCHAR(255),
    id_clientes BIGINT,
    CONSTRAINT pk_pedidos PRIMARY KEY (id_pedidos)
);

CREATE TABLE presentacion
(
    id_presentacion BIGINT NOT NULL,
    nombre          VARCHAR(255),
    CONSTRAINT pk_presentacion PRIMARY KEY (id_presentacion)
);

CREATE TABLE productos
(
    id_productos    BIGINT NOT NULL,
    precio_compra   DECIMAL,
    cantidad        INTEGER,
    id_tipo         BIGINT,
    id_presentacion BIGINT,
    id_categoria    BIGINT,
    CONSTRAINT pk_productos PRIMARY KEY (id_productos)
);

CREATE TABLE tipo
(
    id_tipo BIGINT NOT NULL,
    nombre  VARCHAR(255),
    CONSTRAINT pk_tipo PRIMARY KEY (id_tipo)
);

ALTER TABLE pedidos
    ADD CONSTRAINT FK_PEDIDOS_ON_ID_CLIENTES FOREIGN KEY (id_clientes) REFERENCES clientes (id_clientes);

ALTER TABLE pedido_producto
    ADD CONSTRAINT FK_PEDIDO_PRODUCTO_ON_ID_PEDIDOS FOREIGN KEY (id_pedidos) REFERENCES pedidos (id_pedidos);

ALTER TABLE pedido_producto
    ADD CONSTRAINT FK_PEDIDO_PRODUCTO_ON_ID_PRODUCTOS FOREIGN KEY (id_productos) REFERENCES productos (id_productos);

ALTER TABLE productos
    ADD CONSTRAINT FK_PRODUCTOS_ON_ID_CATEGORIA FOREIGN KEY (id_categoria) REFERENCES categoria (id_categoria);

ALTER TABLE productos
    ADD CONSTRAINT FK_PRODUCTOS_ON_ID_PRESENTACION FOREIGN KEY (id_presentacion) REFERENCES presentacion (id_presentacion);

ALTER TABLE productos
    ADD CONSTRAINT FK_PRODUCTOS_ON_ID_TIPO FOREIGN KEY (id_tipo) REFERENCES tipo (id_tipo);