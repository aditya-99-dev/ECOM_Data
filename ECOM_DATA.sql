CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    city VARCHAR(50)
);

Select * from customers;


CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(100),
    price DECIMAL(10,2),
    stock INT
);


CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT,
    product_id INT,
    quantity INT,
    order_date DATE DEFAULT CURRENT_DATE,

    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);



INSERT INTO customers (name, email, city) VALUES
('Aditya', 'adi@gmail.com', 'Delhi'),
('Rahul', 'rahul@gmail.com', 'Mumbai'),
('Priya', 'priya@gmail.com', 'Bangalore');



INSERT INTO products (product_name, price, stock) VALUES
('Laptop', 70000, 10),
('Mobile', 30000, 20),
('Headphones', 2000, 50);


INSERT INTO orders (customer_id, product_id, quantity) VALUES
(1, 1, 1),
(2, 2, 2),
(1, 3, 3),
(3, 1, 1);






Select c.name,p.product_name, p.price,p.stock, o.quantity, o.order_date, (p.stock*o.quantity) As total_quantity from orders o

Join customers c ON o.customer_id = c.customer_id
Join products p ON o.product_id = p.product_id

SELECT 
    p.product_name,
    COUNT(*) AS total_orders
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.product_name;

SELECT 
    p.product_name,
    p.price,
    SUM(o.quantity) AS total_quantity
FROM orders o
JOIN products p ON o.product_id = p.product_id
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY p.product_name, p.price;
