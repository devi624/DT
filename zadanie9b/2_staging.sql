
CREATE SCHEMA IF NOT EXISTS silver;
CREATE OR REPLACE VIEW silver.categories AS
SELECT
    category_id,
    NULLIF(TRIM(category_name), '') AS category_name,
    NULLIF(TRIM(description), '') AS description
FROM bronze.categories;


CREATE OR REPLACE VIEW silver.suppliers AS
SELECT
    supplier_id,
    NULLIF(TRIM(company_name), '') AS company_name,
    NULLIF(TRIM(contact_name), '') AS contact_name,
    NULLIF(TRIM(contact_title), '') AS contact_title,
    NULLIF(TRIM(address), '') AS address,
    NULLIF(TRIM(city), '') AS city,
    NULLIF(NULLIF(TRIM(region), ''), 'NULL') AS region,
    NULLIF(TRIM(postal_code), '') AS postal_code,
    NULLIF(TRIM(country), '') AS country,
    NULLIF(TRIM(phone), '') AS phone,
    NULLIF(NULLIF(TRIM(fax), ''), 'NULL') AS fax,
    NULLIF(NULLIF(TRIM(home_page), ''), 'NULL') AS home_page
FROM bronze.suppliers;
CREATE OR REPLACE VIEW silver.products AS
SELECT
    product_id,
    NULLIF(TRIM(product_name), '') AS product_name,
    supplier_id,
    category_id,
    NULLIF(TRIM(quantity_per_unit), '') AS quantity_per_unit,
    unit_price,
    units_in_stock,
    units_on_order,
    reorder_level,
    (discontinued = 1) AS discontinued
FROM bronze.products;
CREATE OR REPLACE VIEW silver.customers AS
SELECT
    TRIM(customer_id) AS customer_id,
    NULLIF(TRIM(company_name), '') AS company_name,
    NULLIF(TRIM(contact_name), '') AS contact_name,
    NULLIF(TRIM(contact_title), '') AS contact_title,
    NULLIF(TRIM(address), '') AS address,
    NULLIF(TRIM(city), '') AS city,
    NULLIF(NULLIF(TRIM(region), ''), 'NULL') AS region,
    NULLIF(TRIM(postal_code), '') AS postal_code,
    NULLIF(TRIM(country), '') AS country,
    NULLIF(TRIM(phone), '') AS phone,
    NULLIF(NULLIF(TRIM(fax), ''), 'NULL') AS fax
FROM bronze.customers;
CREATE OR REPLACE VIEW silver.employees AS
SELECT
    employee_id,
    NULLIF(TRIM(last_name), '') AS last_name,
    NULLIF(TRIM(first_name), '') AS first_name,
    NULLIF(TRIM(title), '') AS title,
    NULLIF(TRIM(title_of_courtesy), '') AS title_of_courtesy,
    birth_date,
    hire_date,
    NULLIF(TRIM(address), '') AS address,
    NULLIF(TRIM(city), '') AS city,
    NULLIF(NULLIF(TRIM(region), ''), 'NULL') AS region,
    NULLIF(TRIM(postal_code), '') AS postal_code,
    NULLIF(TRIM(country), '') AS country,
    NULLIF(TRIM(home_phone), '') AS home_phone,
    NULLIF(TRIM(extension), '') AS extension,
    NULLIF(TRIM(notes), '') AS notes,
    reports_to
FROM bronze.employees;
CREATE OR REPLACE VIEW silver.shippers AS
SELECT
    shipper_id,
    NULLIF(TRIM(company_name), '') AS company_name,
    NULLIF(TRIM(phone), '') AS phone
FROM bronze.shippers;

CREATE OR REPLACE VIEW silver.orders AS
SELECT
    order_id,
    TRIM(customer_id) AS customer_id,
    employee_id,
    order_date,
    required_date,
    shipped_date,
    ship_via AS shipper_id,
    freight,
    NULLIF(TRIM(ship_name), '') AS ship_name,
    NULLIF(TRIM(ship_address), '') AS ship_address,
    NULLIF(TRIM(ship_city), '') AS ship_city,
    NULLIF(NULLIF(TRIM(ship_region), ''), 'NULL') AS ship_region,
    NULLIF(TRIM(ship_postal_code), '') AS ship_postal_code,
    NULLIF(TRIM(ship_country), '') AS ship_country
FROM bronze.orders;
CREATE OR REPLACE VIEW silver.order_details AS
SELECT
    order_id,
    product_id,
    unit_price,
    quantity,
    discount
FROM bronze.order_details;