SQL Sales Analytics Project

Description:
A simple relational database project simulating an e-commerce sales system.

Database Structure:

customers

products

orders

order_items

Key Metrics Calculated:

Revenue per order

Revenue per customer

Customer revenue ranking

Top products by revenue

Customers with no purchases

How to run:

mysql -u root < schema.sql
mysql -u root sales_analytics < data.sql
mysql -u root sales_analytics < analysis.sql