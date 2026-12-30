# ABASIM Business | Relational Database

**SQL · Database design & business operations**  
An end-to-end SQL Server database design for a trading company, covering purchasing, inventory, orders, billing and logistics.

[🌐 Portfolio](<https://hazemhany77.github.io/Portfolio/cases/abasim-business.html>) · [GitHub](<https://github.com/HazemHany77/Data-analysis-projects>)

## 📊 Dashboard / database design

### Entity relationship diagram

![Entity relationship diagram](screenshots/erd.png)

### Relational mapping

![Relational mapping](screenshots/mapping.png)

## 🛠 Tools & workflow

- Translate business requirements into entities, attributes, cardinalities and keys.
- Create an ERD and relational mapping before implementing the database.
- Implement 16 relational tables, including associative order/purchase details and separate phone records.
- T-SQL: DDL, inserts and queries, joins, aggregations, CTEs, window functions, permissions and transactions.
- Use demonstration data; operational OLTP design, rather than a star or snowflake analytics schema.

## Business scenario

- ABASIM BUSINESS is a trading company that purchases products from suppliers and sells them to customers through its online store. Each product has a unique product ID, name, description, current selling price, image, and available stock quantity. Each category has a unique category ID and category name. A category can contain many products, but each product belongs to only one category.
- Each supplier has a unique supplier ID, company name, VAT number, and headquarters address. A supplier can supply many products, but only one supplier supplies each product. Each purchase has a purchase ID, purchase date, payment method, and payment due date. Each purchase is made from one supplier and can include several products. A supplier can have many purchases. Purchase details record each product’s quantity and unit purchase price. The same product can be included in different purchases.
- The company has two warehouses. Each warehouse has a unique warehouse number and a location. Each warehouse contains several containers. Each container has a unique container number and belongs to exactly one warehouse. The warehouse number is recorded for each container to identify its warehouse. A container can hold several products, but each product is stored in only one container.
- Each customer has a unique customer ID, name, one address, and one or more phone numbers. A customer can place many orders, but each order belongs to one customer. Each order has a unique order ID, order date, order status, payment method, and delivery method. Each order can contain several products, and each product can appear in many orders. Order details record the quantity and selling price of each product in an order. This price stays the same even if the product’s current price changes.
- Each invoice has an invoice ID, invoice number, series, issue date, payment due date, currency, and seller and customer billing details. It shows the products, quantities, prices, and tax rates from the order details. Product totals, tax amounts, and the invoice total are calculated using this information. Each order has exactly one invoice, and each invoice belongs to exactly one order.
- Each payment has a unique payment ID, amount paid, payment date, and payment method, and belongs to one order. An unpaid order has no payment record, while a paid order has exactly one payment covering its full invoice total.
- Each shipping company has a company ID and name. One shipping company can handle many shipments. Each shipment has a shipment ID, tracking number, status, shipping date, and delivery date. Each shipment belongs to one order and one shipping company. An order can have zero or one shipment. Delivery can be to the customer’s home address or a parcel locker. For locker delivery, the locker location is recorded in the shipment. Each employee has a unique employee ID, name, address, job title, salary, and nationality.

## Database schema

- Employees, Warehouse, Containers, Categories, Suppliers, Purchases, Products, Purchase_details, Customers, Phone_number, Orders, Order_details, Invoice, Payment, Shipping_company and Shipment.
- Order prices are recorded separately from current product prices. Invoices, payments and shipments are tied to orders.

## 📁 Project files

- [Real scenario.sql](https://github.com/HazemHany77/Data-analysis-projects/blob/main/SQL/abasim-business/Real%20scenario.sql)
- [Real.docx](https://github.com/HazemHany77/Data-analysis-projects/blob/main/SQL/abasim-business/Real.docx)
- [ERD.pdf](https://github.com/HazemHany77/Data-analysis-projects/blob/main/SQL/abasim-business/ERD.pdf)
- [Mapping.pdf](https://github.com/HazemHany77/Data-analysis-projects/blob/main/SQL/abasim-business/Mapping.pdf)

## Explore

Read the business scenario and diagrams first, then review the SQL Server script. Review permissions, database creation and transaction statements before running in a sandbox.
