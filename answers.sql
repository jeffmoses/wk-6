 # SQL query to get employee information and their office code using an INNER JOIN.

-- Select the required columns from both the employees and offices tables.
SELECT
    e.firstName,
    e.lastName,
    e.email,
    o.officeCode
-- Specify the employees table as the primary table with an alias 'e'.
FROM
    employees e
-- Use INNER JOIN to combine rows from both tables where the join condition is met.
INNER JOIN
    offices o
-- The join condition is based on the 'officeCode' column, which is a common identifier in both tables.
ON
    e.officeCode = o.officeCode;


 #SQL query to get product details using a LEFT JOIN with product lines.

-- Select the required columns from both the products and productlines tables.
SELECT
    p.productName,
    p.productVendor,
    pl.productLine
-- Specify the products table as the primary table with an alias 'p'.
FROM
    products p
-- Use LEFT JOIN to return all records from the left table (products) and the matched records from the right table (productlines).
LEFT JOIN
    productlines pl
-- The join condition is based on the 'productLine' column.
ON
    p.productLine = pl.productLine;


 # SQL query to get order and customer information for the first 10 orders using a RIGHT JOIN.

-- Select the required columns from both the orders and customers tables.
SELECT
    o.orderDate,
    o.shippedDate,
    o.status,
    c.customerNumber
-- Specify the customers table as the primary table with an alias 'c'.
FROM
    customers c
-- Use RIGHT JOIN to return all records from the right table (orders) and the matched records from the left table (customers).
RIGHT JOIN
    orders o
-- The join condition is based on the 'customerNumber' column.
ON
    c.customerNumber = o.customerNumber
-- Use LIMIT to retrieve only the first 10 orders from the result set.
LIMIT 10;
