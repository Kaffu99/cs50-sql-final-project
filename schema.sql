-- In this SQL file, write (and comment!) the schema of your database, including the CREATE TABLE, CREATE INDEX, CREATE VIEW, etc. statements that compose it
drop table if exists users;
drop table if exists product;
drop table if exists orders;
drop table if exists delivery;
drop table if exists inventory;
drop view if exists product_stock;

create table users (
id int ,
name text,
email text UNIQUE,
primary key (id)
);

create table product(
    id int,
    name TEXT,
    price REAL,
    primary key(id)
);

-- Each row in orders represents one product ordered by a user
create table orders (
    id int,
    product_id int,
    user_id int,
    order_date timestamp,
    category TEXT,
    primary key (id),
    foreign key (user_id) references users(id),
    foreign key (product_id) references product(id)
);

create table delivery (
    id int,
    order_id int,
    expected_date DATE,
    status TEXT,
    primary key (id),
    foreign key (order_id) references orders(id)
);


create table inventory(
    id int,
    product_id int,
    quantity int,
    checked TEXT check(checked in('available','unavailable')),
    primary key(id),
    foreign key(product_id) references product(id)
);

create index products
on product (name);


create view product_stock AS
select product.name,
       product.price,
       inventory.quantity,
       inventory.checked
       from product join inventory
       on product.id=inventory.product_id;

