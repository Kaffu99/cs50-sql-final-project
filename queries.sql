-- In this SQL file, write (and comment!) the typical SQL queries users will run on your database
--for users to filter data
select name,price from product where price <=30.00;


--for employees to see the data
select users.name,users.email,orders.order_date,orders.category from users
join orders
on users.id=orders.user_id;

--to see the full picture like product name,price,quantity and if it is available in inventory or not to let the users know
select * from product_stock;

--name of the users
INSERT INTO users (id, name, email) VALUES
(1, 'Alice Johnson', 'alice@example.com'),
(2, 'Brian Smith', 'brian@example.com'),
(3, 'Carla Ruiz', 'carla@example.com'),
(4, 'David Kim', 'david@example.com');


--name of the products
INSERT INTO product (id, name, price) VALUES
(1, 'Laptop', 899.99),
(2, 'Wireless Mouse', 19.99),
(3, 'Mechanical Keyboard', 79.99),
(4, 'USB-C Cable', 9.99),
(5, 'Webcam HD', 49.99);



--checking if products are available are not
INSERT INTO inventory (id, product_id, quantity, checked) VALUES
(1, 1, 15, 'available'),
(2, 2, 120, 'available'),
(3, 3, 35, 'available'),
(4, 4, 5, 'unavailable'),
(5, 5, 60, 'available');


--products which are ordered by users
INSERT INTO orders (id, user_id, order_date, product_id,category) VALUES
(1, 1, '2025-01-10 14:25:00',2, 'electronics'),
(2, 2, '2025-01-15 09:13:00',4, 'accessories'),
(3, 1, '2025-01-20 18:30:00',1,'electronics'),
(4, 3, '2025-01-25 11:45:00',3,'computer parts');


--for calculating expected data of araivable of the product
INSERT INTO delivery (id, order_id, expected_date, status) VALUES
(1, 1, '2025-01-12', 'Shipped'),
(2, 2, '2025-01-18', 'Delivered'),
(3, 3, '2025-01-23', 'Processing'),
(4, 4, '2025-01-28', 'Shipped');
