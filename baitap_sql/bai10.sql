CREATE DATABASE WarehouseManagement;
USE WarehouseManagement;
CREATE TABLE Product (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
    product_type VARCHAR(50),
    product_price DECIMAL(10,2) NOT NULL,

    CHECK (product_price > 0)
);
CREATE TABLE Warehouse (
    warehouse_id INT PRIMARY KEY AUTO_INCREMENT,
    warehouse_name VARCHAR(100) NOT NULL,
    address VARCHAR(255)
);
CREATE TABLE Stock (
    warehouse_id INT,
    product_id INT,
    quantity_in_stock INT NOT NULL DEFAULT 0,

    PRIMARY KEY (warehouse_id, product_id),

    FOREIGN KEY (warehouse_id)
        REFERENCES Warehouse(warehouse_id),

    FOREIGN KEY (product_id)
        REFERENCES Product(product_id),

    CHECK (quantity_in_stock >= 0)
);
CREATE TABLE OrderInfo (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    order_date DATE NOT NULL,
    delivery_date DATE,
    total_order_value DECIMAL(12,2) DEFAULT 0,

    CHECK (total_order_value >= 0)
);
CREATE TABLE OrderDetail (
    order_id INT,
    product_id INT,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,

    PRIMARY KEY (order_id, product_id),

    FOREIGN KEY (order_id)
        REFERENCES OrderInfo(order_id),

    FOREIGN KEY (product_id)
        REFERENCES Product(product_id),

    CHECK (quantity > 0),
    CHECK (unit_price > 0)
);

SELECT
    w.warehouse_name,
    p.product_name,
    s.quantity_in_stock
FROM Stock s
JOIN Warehouse w
    ON s.warehouse_id = w.warehouse_id
JOIN Product p
    ON s.product_id = p.product_id;
    
    
    SELECT
    o.order_id,
    p.product_name,
    od.quantity,
    od.unit_price
FROM OrderDetail od
JOIN OrderInfo o
    ON od.order_id = o.order_id
JOIN Product p
    ON od.product_id = p.product_id;