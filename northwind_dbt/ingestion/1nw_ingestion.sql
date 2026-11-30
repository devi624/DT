CREATE SCHEMA IF NOT EXISTS bronze;

CREATE TABLE IF NOT EXISTS bronze.categories (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(50) NOT NULL,
    description TEXT,
    picture TEXT
);

CREATE TABLE IF NOT EXISTS bronze.suppliers (
    supplier_id INT PRIMARY KEY,
    company_name VARCHAR(100) NOT NULL,
    contact_name VARCHAR(100),
    contact_title VARCHAR(100),
    address VARCHAR(150),
    city VARCHAR(50),
    region VARCHAR(50),
    postal_code VARCHAR(20),
    country VARCHAR(50),
    phone VARCHAR(30),
    fax VARCHAR(30),
    home_page TEXT
);

CREATE TABLE IF NOT EXISTS bronze.products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    supplier_id INT REFERENCES bronze.suppliers(supplier_id),
    category_id INT REFERENCES bronze.categories(category_id),
    quantity_per_unit VARCHAR(50),
    unit_price NUMERIC(10, 2),
    units_in_stock INT,
    units_on_order INT,
    reorder_level INT,
    discontinued INT
);

CREATE TABLE IF NOT EXISTS bronze.customers (
    customer_id VARCHAR(10) PRIMARY KEY,
    company_name VARCHAR(100) NOT NULL,
    contact_name VARCHAR(100),
    contact_title VARCHAR(100),
    address VARCHAR(150),
    city VARCHAR(50),
    region VARCHAR(50),
    postal_code VARCHAR(20),
    country VARCHAR(50),
    phone VARCHAR(30),
    fax VARCHAR(30)
);

CREATE TABLE IF NOT EXISTS bronze.employees (
    employee_id INT PRIMARY KEY,
    last_name VARCHAR(50) NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    title VARCHAR(100),
    title_of_courtesy VARCHAR(30),
    birth_date TIMESTAMP,
    hire_date TIMESTAMP,
    address VARCHAR(150),
    city VARCHAR(50),
    region VARCHAR(50),
    postal_code VARCHAR(20),
    country VARCHAR(50),
    home_phone VARCHAR(30),
    extension VARCHAR(10),
    photo TEXT,
    notes TEXT,
    reports_to INT,
    photo_path VARCHAR(255)
);

CREATE TABLE IF NOT EXISTS bronze.shippers (
    shipper_id INT PRIMARY KEY,
    company_name VARCHAR(100) NOT NULL,
    phone VARCHAR(30)
);

CREATE TABLE IF NOT EXISTS bronze.orders (
    order_id INT PRIMARY KEY,
    customer_id VARCHAR(10) REFERENCES bronze.customers(customer_id),
    employee_id INT REFERENCES bronze.employees(employee_id),
    order_date TIMESTAMP,
    required_date TIMESTAMP,
    shipped_date TIMESTAMP,
    ship_via INT REFERENCES bronze.shippers(shipper_id),
    freight NUMERIC(10, 2),
    ship_name VARCHAR(100),
    ship_address VARCHAR(150),
    ship_city VARCHAR(50),
    ship_region VARCHAR(50),
    ship_postal_code VARCHAR(20),
    ship_country VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS bronze.order_details (
    order_id INT REFERENCES bronze.orders(order_id),
    product_id INT REFERENCES bronze.products(product_id),
    unit_price NUMERIC(10, 2) NOT NULL,
    quantity INT NOT NULL,
    discount NUMERIC(5, 4) NOT NULL,
    PRIMARY KEY (order_id, product_id)
);

BEGIN;

\COPY bronze.categories FROM 'data/categories.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');
\COPY bronze.suppliers FROM 'data/suppliers.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');
\COPY bronze.products FROM 'data/products.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');
\COPY bronze.customers FROM 'data/customers.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');
\COPY bronze.employees FROM 'data/employees.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');
\COPY bronze.shippers FROM 'data/shippers.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');
\COPY bronze.orders FROM 'data/orders.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');
\COPY bronze.order_details FROM 'data/order_details.csv' WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');

COMMIT;
