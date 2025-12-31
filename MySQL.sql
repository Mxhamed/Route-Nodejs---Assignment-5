-- Task 1
-- Create Suppliers Table
CREATE TABLE Suppliers (
    supplier_id INT AUTO_INCREMENT PRIMARY KEY,
    supplier_name TEXT NOT NULL,
    contact_number TEXT
);

-- Create Products Table
CREATE TABLE Products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name TEXT NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    stock_quantity INT NOT NULL DEFAULT 0,
    supplier_id INT,
    FOREIGN KEY (supplier_id) REFERENCES suppliers(supplier_id)
        ON DELETE SET NULL
        ON UPDATE CASCADE
);

-- Create Sales Table
CREATE TABLE Sales (
    sale_id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT NOT NULL,
    quantity_sold INT NOT NULL,
    sale_date DATE NOT NULL,
    FOREIGN KEY (product_id) REFERENCES products(product_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

-- Task 2
ALTER TABLE Products
ADD COLUMN category VARCHAR(100);

-- Task 3
ALTER TABLE Products
DROP COLUMN category;

-- Task 4
ALTER TABLE Suppliers
MODIFY COLUMN contact_number VARCHAR(15);

-- Task 5
ALTER TABLE Products
MODIFY COLUMN product_name TEXT NOT NULL;

-- Task 6a
INSERT INTO Suppliers (supplier_name, contact_number)
VALUES ('FreshFoods', '01001234567');

-- i. Milk
INSERT INTO Products (product_name, price, stock_quantity, supplier_id)
VALUES ('Milk', 15.00, 50, 1);

-- ii. Bread
INSERT INTO Products (product_name, price, stock_quantity, supplier_id)
VALUES ('Bread', 10.00, 30, 1);

-- iii. Eggs
INSERT INTO Products (product_name, price, stock_quantity, supplier_id)
VALUES ('Eggs', 20.00, 40, 1);

-- Task 6c
INSERT INTO Sales (product_id, quantity_sold, sale_date)
VALUES (1, 2, '2025-05-20');

-- Task 7
UPDATE products
SET price = 25.00
WHERE product_name = 'Bread';

-- Task 8
DELETE FROM Products
WHERE product_name = 'Eggs';

-- Task 9
SELECT 
  p.product_id,
  p.product_name,
  COALESCE(SUM(s.quantity_sold), 0) AS total_quantity_sold
FROM products p
LEFT JOIN sales s ON p.product_id = s.product_id
GROUP BY p.product_id, p.product_name;

-- Task 10
SELECT 
  product_id,
  product_name,
  stock_quantity
FROM products
WHERE stock_quantity = (
  SELECT MAX(stock_quantity)
  FROM products
);

-- Alternative Using ORDER BY and LIMIT:
SELECT 
  product_id,
  product_name,
  stock_quantity
FROM products
ORDER BY stock_quantity DESC
LIMIT 1;

-- Task 11
SELECT 
  supplier_id,
  supplier_name,
  contact_number
FROM suppliers
WHERE supplier_name LIKE 'F%';

-- Task 12
SELECT 
  p.product_id,
  p.product_name,
  p.price,
  p.stock_quantity
FROM products p
LEFT JOIN sales s ON p.product_id = s.product_id
WHERE s.sale_id IS NULL;

-- Task 13
SELECT 
  s.sale_id,
  p.product_name,
  s.quantity_sold,
  s.sale_date
FROM sales s
INNER JOIN products p ON s.product_id = p.product_id;