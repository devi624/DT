
CREATE SCHEMA IF NOT EXISTS gold;


CREATE TABLE IF NOT EXISTS gold.dim_category (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(50) NOT NULL,
    description TEXT
);

CREATE TABLE IF NOT EXISTS gold.dim_supplier (
    supplier_id INT PRIMARY KEY,
    company_name VARCHAR(100) NOT NULL,
    contact_name VARCHAR(100),
    contact_title VARCHAR(100),
    address VARCHAR(150),
    city VARCHAR(50),
    region VARCHAR(50),
    postal_code VARCHAR(20),
    country VARCHAR(50),
    phone VARCHAR(30)
);

CREATE TABLE IF NOT EXISTS gold.dim_product (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category_id INT REFERENCES gold.dim_category(category_id),
    supplier_id INT REFERENCES gold.dim_supplier(supplier_id),
    quantity_per_unit VARCHAR(50),
    unit_price NUMERIC(10, 2),
    units_in_stock INT,
    units_on_order INT,
    reorder_level INT,
    discontinued BOOLEAN
);
CREATE TABLE IF NOT EXISTS gold.dim_customer (
    customer_id VARCHAR(10) PRIMARY KEY,
    company_name VARCHAR(100) NOT NULL,
    contact_name VARCHAR(100),
    contact_title VARCHAR(100),
    address VARCHAR(150),
    city VARCHAR(50),
    region VARCHAR(50),
    postal_code VARCHAR(20),
    country VARCHAR(50),
    phone VARCHAR(30)
);
CREATE TABLE IF NOT EXISTS gold.dim_employee (
    employee_id INT PRIMARY KEY,
    full_name VARCHAR(120) NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    title VARCHAR(100),
    title_of_courtesy VARCHAR(30),
    birth_date DATE,
    hire_date DATE,
    city VARCHAR(50),
    region VARCHAR(50),
    country VARCHAR(50),
    reports_to INT
);

CREATE TABLE IF NOT EXISTS gold.dim_shipper (
    shipper_id INT PRIMARY KEY,
    company_name VARCHAR(100) NOT NULL,
    phone VARCHAR(30)
);
CREATE TABLE IF NOT EXISTS gold.dim_date (
    date_id INT PRIMARY KEY,
    full_date DATE NOT NULL,
    day INT NOT NULL,
    month INT NOT NULL,
    month_name VARCHAR(20) NOT NULL,
    quarter INT NOT NULL,
    year INT NOT NULL,
    day_of_week INT NOT NULL,
    day_name VARCHAR(20) NOT NULL,
    is_weekend BOOLEAN NOT NULL
);
CREATE TABLE IF NOT EXISTS gold.fact_sales (
    sales_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL REFERENCES gold.dim_product(product_id),
    customer_id VARCHAR(10) NOT NULL REFERENCES gold.dim_customer(customer_id),
    employee_id INT NOT NULL REFERENCES gold.dim_employee(employee_id),
    shipper_id INT REFERENCES gold.dim_shipper(shipper_id),
    order_date_id INT NOT NULL REFERENCES gold.dim_date(date_id),
    required_date_id INT REFERENCES gold.dim_date(date_id),
    shipped_date_id INT REFERENCES gold.dim_date(date_id),
    unit_price NUMERIC(10, 2) NOT NULL,
    quantity INT NOT NULL,
    discount NUMERIC(5, 4) NOT NULL,
    freight NUMERIC(10, 2),
    total_amount NUMERIC(12, 2) NOT NULL
);

CREATE INDEX IF NOT EXISTS idx_dim_product_category_id ON gold.dim_product(category_id);
CREATE INDEX IF NOT EXISTS idx_dim_product_supplier_id ON gold.dim_product(supplier_id);
CREATE INDEX IF NOT EXISTS idx_fact_sales_order_id ON gold.fact_sales(order_id);
CREATE INDEX IF NOT EXISTS idx_fact_sales_product_id ON gold.fact_sales(product_id);
CREATE INDEX IF NOT EXISTS idx_fact_sales_customer_id ON gold.fact_sales(customer_id);
CREATE INDEX IF NOT EXISTS idx_fact_sales_employee_id ON gold.fact_sales(employee_id);
CREATE INDEX IF NOT EXISTS idx_fact_sales_shipper_id ON gold.fact_sales(shipper_id);
CREATE INDEX IF NOT EXISTS idx_fact_sales_order_date_id ON gold.fact_sales(order_date_id);
CREATE INDEX IF NOT EXISTS idx_fact_sales_required_date_id ON gold.fact_sales(required_date_id);
CREATE INDEX IF NOT EXISTS idx_fact_sales_shipped_date_id ON gold.fact_sales(shipped_date_id);

-- 4. Zabezpečenie idempotencie pred opätovným naplnením
TRUNCATE TABLE
    gold.fact_sales,
    gold.dim_product,
    gold.dim_category,
    gold.dim_supplier,
    gold.dim_customer,
    gold.dim_employee,
    gold.dim_shipper,
    gold.dim_date
RESTART IDENTITY;


INSERT INTO gold.dim_category (category_id, category_name, description)
SELECT
    category_id,
    category_name,
    description
FROM silver.categories;

INSERT INTO gold.dim_supplier (
    supplier_id, company_name, contact_name, contact_title,
    address, city, region, postal_code, country, phone
)
SELECT
    supplier_id, company_name, contact_name, contact_title,
    address, city, region, postal_code, country, phone
FROM silver.suppliers;

INSERT INTO gold.dim_product (
    product_id, product_name, category_id, supplier_id,
    quantity_per_unit, unit_price, units_in_stock, units_on_order,
    reorder_level, discontinued
)
SELECT
    product_id, product_name, category_id, supplier_id,
    quantity_per_unit, unit_price, units_in_stock, units_on_order,
    reorder_level, discontinued
FROM silver.products;

INSERT INTO gold.dim_customer (
    customer_id, company_name, contact_name, contact_title,
    address, city, region, postal_code, country, phone
)
SELECT
    customer_id, company_name, contact_name, contact_title,
    address, city, region, postal_code, country, phone
FROM silver.customers;

INSERT INTO gold.dim_employee (
    employee_id, full_name, first_name, last_name, title,
    title_of_courtesy, birth_date, hire_date, city, region, country, reports_to
)
SELECT
    employee_id,
    CONCAT(first_name, ' ', last_name) AS full_name,
    first_name,
    last_name,
    title,
    title_of_courtesy,
    birth_date::DATE,
    hire_date::DATE,
    city,
    region,
    country,
    reports_to
FROM silver.employees;

INSERT INTO gold.dim_shipper (shipper_id, company_name, phone)
SELECT
    shipper_id,
    company_name,
    phone
FROM silver.shippers;

INSERT INTO gold.dim_date (
    date_id, full_date, day, month, month_name,
    quarter, year, day_of_week, day_name, is_weekend
)
SELECT DISTINCT
    TO_CHAR(d, 'YYYYMMDD')::INT AS date_id,
    d AS full_date,
    EXTRACT(DAY FROM d)::INT AS day,
    EXTRACT(MONTH FROM d)::INT AS month,
    TRIM(TO_CHAR(d, 'Month')) AS month_name,
    EXTRACT(QUARTER FROM d)::INT AS quarter,
    EXTRACT(YEAR FROM d)::INT AS year,
    EXTRACT(ISODOW FROM d)::INT AS day_of_week,
    TRIM(TO_CHAR(d, 'Day')) AS day_name,
    EXTRACT(ISODOW FROM d) IN (6, 7) AS is_weekend
FROM (
    SELECT order_date::DATE AS d FROM silver.orders WHERE order_date IS NOT NULL
    UNION
    SELECT required_date::DATE AS d FROM silver.orders WHERE required_date IS NOT NULL
    UNION
    SELECT shipped_date::DATE AS d FROM silver.orders WHERE shipped_date IS NOT NULL
) dates;

INSERT INTO gold.fact_sales (
    order_id, product_id, customer_id, employee_id, shipper_id,
    order_date_id, required_date_id, shipped_date_id,
    unit_price, quantity, discount, freight, total_amount
)
SELECT
    o.order_id,
    od.product_id,
    o.customer_id,
    o.employee_id,
    o.shipper_id,
    TO_CHAR(o.order_date, 'YYYYMMDD')::INT AS order_date_id,
    CASE WHEN o.required_date IS NOT NULL THEN TO_CHAR(o.required_date, 'YYYYMMDD')::INT END AS required_date_id,
    CASE WHEN o.shipped_date IS NOT NULL THEN TO_CHAR(o.shipped_date, 'YYYYMMDD')::INT END AS shipped_date_id,
    od.unit_price,
    od.quantity,
    od.discount,
    o.freight,
    ROUND((od.unit_price * od.quantity * (1 - od.discount))::NUMERIC, 2) AS total_amount
FROM silver.order_details od
JOIN silver.orders o ON od.order_id = o.order_id
WHERE o.order_date IS NOT NULL;

COMMIT;