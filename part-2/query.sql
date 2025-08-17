-- Companies
CREATE TABLE companies (
    id          BIGINT PRIMARY KEY,
    name        VARCHAR(255) NOT NULL
);

-- Warehouses 
CREATE TABLE warehouses (
    id          BIGINT PRIMARY KEY,
    company_id  BIGINT NOT NULL REFERENCES companies(id),
    name        VARCHAR(255) NOT NULL,
    location    VARCHAR(255)
);

-- Products
CREATE TABLE products (
    id          BIGINT PRIMARY KEY,
    company_id  BIGINT NOT NULL REFERENCES companies(id),
    name        VARCHAR(255) NOT NULL,
    sku         VARCHAR(100) NOT NULL,
    price       DECIMAL(10,2) NOT NULL,
    is_bundle   BOOLEAN DEFAULT FALSE,
    UNIQUE(company_id, sku)
);

-- Product bundles 
CREATE TABLE product_bundles (
    bundle_id    BIGINT NOT NULL REFERENCES products(id),
    component_id BIGINT NOT NULL REFERENCES products(id),
    quantity     INT NOT NULL,
    PRIMARY KEY (bundle_id, component_id)
);

-- Suppliers
CREATE TABLE suppliers (
    id          BIGINT PRIMARY KEY,
    name        VARCHAR(255) NOT NULL,
    email       VARCHAR(255),
    phone       VARCHAR(50)
);

-- Suppliers provide products
CREATE TABLE supplier_products (
    supplier_id  BIGINT NOT NULL REFERENCES suppliers(id),
    product_id   BIGINT NOT NULL REFERENCES products(id),
    PRIMARY KEY (supplier_id, product_id)
);

-- Inventory 
CREATE TABLE inventory (
    id           BIGINT PRIMARY KEY,
    product_id   BIGINT NOT NULL REFERENCES products(id),
    warehouse_id BIGINT NOT NULL REFERENCES warehouses(id),
    quantity     INT NOT NULL DEFAULT 0,
    UNIQUE (product_id, warehouse_id)
);

-- Inventory history 
CREATE TABLE inventory_history (
    id            BIGINT PRIMARY KEY,
    inventory_id  BIGINT NOT NULL REFERENCES inventory(id),
    change_amount INT NOT NULL,
    change_type   VARCHAR(50) NOT NULL, -- INBOUND / OUTBOUND / ADJUSTMENT
    note          TEXT
);
