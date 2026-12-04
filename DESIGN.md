
## Scope

In this section you should answer the following questions:

* What is the purpose of your database?
- It's a online service platform where people/users order products.
- It shows when will the delivery will arrive.
- It is also serves as a platform for retailer to sell product online.

* Which people, places, things, etc. are you including in the scope of your database?
- USERS - they use database to order products.
- ORDERS - This table contains product id and user id which means  it stores their ordered product of users.
- delivery-This shows when the delivery will arrive.
- Product-This contains products names and prices.
- Inventory-This tell the staff as well as users if the product is in stock(Available) or unstock(Unavailable).


* Which people, places, things, etc. are *outside* the scope of your database?
- The database does not include peoples whose product are listed in the database.
- Have any contact related information on the retailers.
- Database does not have a tracking system of drivers.
- A paying System.



## Functional Requirements

In this section you should answer the following questions:

* What should a user be able to do with your database?
- Users can order product online.
- Users can view delivery information ,such as expected delivery date.


* What's beyond the scope of what a user should be able to do with your database?
- if Users have complaints about the product they cannot complaint as the database itself does not have contact related information about retailers.


## Representation

### Entities

In this section you should answer the following questions:

* Which entities will you choose to represent in your database?
As my database is base on online delivery platform we are going to use users which will represent peoples,orders for the product people order,delivery for to deliver the product,inventory for to check the product is available in the base and product for to represent the item on the website or database.


* What attributes will those entities have?
As for attributes for users table user_id,name,email , for orders id,user_id,timestamp,category,for delivery id,order_id,expected_date and status ,for product id,name,price and for inventory id,product_id,quantity and checked

* Why did you choose the types you did?
For types we are going to use most common one  integers for id,TEXT for product name,user name,float for prices,date for expected_date,timestamp for to know when the order was placed as well as when i will arrive.

* Why did you choose the constraints you did?
We will be using primary key to uniquely identify data and foriegn key to connect two table e.g user to order table ,order table to delivery table


### Relationships

In this section you should include your entity relationship diagram and describe the relationships between the entities in your database.

## Optimizations

In this section you should answer the following questions:

* Which optimizations (e.g., indexes, views) did you create? Why?
We use index for product table so peoples can see the desired product as fast as they can and i created view for us to see everything releated to products in one go basically for efficiency.


## Limitations

In this section you should answer the following questions:

* What are the limitations of your design?
- Database wont be able to track location.
- users wont be able to complaint about the product.
- Users can only order one product at a time.


* What might your database not be able to represent very well?
- Real-time delivery tracking is not supported.
- users cannot contact retailers directly through the database.
- Inventory updates must be performed manually; the process is not automated.
