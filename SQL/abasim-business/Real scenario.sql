--- Creating the database 
Create database Abasimbusiness;
Go

--- Using database 
Use Abasimbusiness;

/* ------------- DDL ------------- */

--------- Employee

Create table Employees(
Employee_ID int identity(1,1) primary key ,
Name varchar(50) not null ,
Address varchar(50) not null ,
Salary int not null,
Nationality varchar(50) not null,
Job_Title varchar(50) not null);

--------- Warehouse 

Create table Warehouse(
Warehouse_number int primary key ,
Warehouse_location varchar(50) not null );

--------- Containers

Create table Containers(
Container_number int primary key ,
Warehouse_number int not null ,

Constraint FK_warehouse_container foreign key (Warehouse_number) references Warehouse (Warehouse_number) );

--------- Categories

Create table Categories(
Category_ID int primary key ,
Category_name varchar(50) not null );

--------- Suppliers 

Create table Suppliers(
Supplier_ID int primary key , 
Company_name varchar(50) not null , 
Head_quarter_location varchar(50) not null,
VAT_number varchar(50) unique not null );

--------- Purchases

Create table Purchases(
Purchase_ID int identity(1,1) primary key,
Supplier_ID int not null ,
Payment_method varchar(50) not null,
Purchase_date date not null ,
Payment_due_date date not null,

Constraint FK_supplier_purchase foreign key (Supplier_ID) references Suppliers(Supplier_ID) );

--------- Products

Create table Products(
Product_ID int identity(1,1) primary key,
Product_name varchar(50) not null ,
Stock_quantity int not null,
Description varchar(100) , 
Image_URL varchar(4000) null,
Current_selling_price decimal(12,2) not null,
Supplier_ID int not null,
Category_ID int not null ,
Container_number int not null,

Constraint FK_supplier_product foreign key (Supplier_ID) references Suppliers(Supplier_ID),
Constraint FK_category_product foreign key (Category_ID) references Categories(Category_ID),
Constraint FK_container_Product foreign key (Container_number) references Containers(Container_number));

--------- Purchase details

Create table Purchase_details(
Purchase_ID int ,
Product_ID int ,
Unite_purchased_price decimal(12, 4) not null,
Quantity_pruchases int not null ,

Constraint PK_purchase_product primary key (Purchase_ID,Product_ID),
Constraint FK_pruchase_details foreign key (Purchase_ID) references Purchases(Purchase_ID),
Constraint FK_product_purchase_details foreign key (Product_ID) references Products(Product_ID));

--------- Customers

Create table Customers(
Customer_ID int identity(1,1) primary key,
Customer_name varchar(50) not null,
Address varchar(50) not null)

--------- Phone number

Create table Phone_number(
Phone varchar(50),
Customer_ID int ,

Constraint PK_phone_customer primary key (Customer_ID,Phone),
Constraint FK_phone_customer foreign key (Customer_ID) references Customers(Customer_ID));

--------- Orders

Create table Orders(
Order_ID int identity(1,1) primary key,
Customer_ID int not null ,
Order_date date not null,
Payment_method varchar(50) not null,
Delivery_method varchar(50) not null,
Order_status varchar(50) not null,

Constraint FK_customer_orders foreign key (Customer_ID) references Customers(Customer_ID));

--------- Order details

Create table Order_details(
Order_ID int , 
Product_ID int ,
Tax_rate decimal(12,2) not null,
Unit_selling_price decimal(12,2) not null,
Product_quantity int not null,

Constraint PK_order_product primary key (Product_ID,Order_ID),
Constraint FK_order_order_details foreign key (Order_ID) references Orders(Order_ID),
Constraint FK_product_order_details foreign key (Product_ID) references Products(Product_ID));

--------- Invoice

Create table Invoice(
Invoice int identity(1,1) primary key,
Order_ID int unique not null,
Series varchar(100) not null,
Payment_due_date date not null,
Customer_details varchar(100) not null,
Seller_details varchar(100) not null,
Invoice_number int not null,
Currency varchar(50) not null ,
Issue_date date not null,

Constraint FK_invoice_order foreign key (Order_ID) references Orders(Order_ID));

--------- Payment 

Create table Payment(
Payment_ID int identity(1,1) primary key,
Order_ID int unique not null,
Amount_paid decimal(12,2) not null,
Payment_method varchar(50) not null,
Payment_date date not null,

Constraint FK_payment_order foreign key (Order_ID) references Orders(Order_ID));

--------- Shipping company

Create table Shipping_company(
Company_ID int primary key,
Company_name varchar(50) not null)

--------- Shipment 

Create table Shipment(
Shipment_ID int identity(1,1) primary key,
Company_ID int not null,
Order_ID int unique not null,
Tracking_number varchar(50) not null,
Shipping_date date not null,
Locker_location varchar(50) null,
Delivery_date date null,
Shipment_status varchar(50) not null,

Constraint FK_shipment_company foreign key (Company_ID) references Shipping_company(Company_ID),
Constraint FK_order_shipment foreign key (Order_ID) references Orders(Order_ID));



------------- View --------------

Select * from Categories
Select * from Containers
Select * from Customers
Select * from Employees
Select * from Invoice
Select * from Orders
Select * from Order_details
Select * from Payment
Select * from Phone_number
Select * from Products
Select * from Purchase_details
Select * from Purchases
Select * from Shipment
Select * from Shipping_company
Select * from Suppliers
Select * from Warehouse

/*------------- DML & DQL ------------*/

-- Inserting date --

Insert into Warehouse (Warehouse_number, Warehouse_location) 
Values
(1, 'Bucharest'),
(2, 'Cluj');

Insert into Containers (Container_number, Warehouse_number)
Values
(101, 1),
(102, 1),
(201, 2),
(202, 2);

Insert into Categories (Category_ID, Category_name)
Values
(1, 'Stationery'),
(2, 'Kitchenware'),
(3, 'Lighting'),
(4, 'Candles');

Insert into Suppliers (Supplier_ID, Company_name, Head_quarter_location, VAT_number)
Values
(1, 'Office Supply', 'Bucharest', 'DEMO001'),
(2, 'Kitchen Supply', 'Cluj', 'DEMO002'),
(3, 'Light Supply', 'Brasov', 'DEMO003'),
(4, 'Candle Supply', 'Timisoara', 'DEMO004');

Insert into Employees (Name, Address, Salary, Nationality, Job_Title)
Values
('Ahmed', 'Bucharest', 4000, 'Egyptian', 'Sales'),
('Sara', 'Cluj', 5000, 'Romanian', 'Accountant'),
('Omar', 'Bucharest', 4000, 'Egyptian', 'Sales'),
('Maria', 'Cluj', 4500, 'Romanian', 'Warehouse Assistant'),
('Ali', 'Bucharest', 6000, 'Egyptian', 'Manager'),
('Andrei', 'Cluj', 4500, 'Romanian', 'Warehouse Assistant');


-- Product IDs will be 1 through 8.
Insert into Products (Product_name, Stock_quantity, Description, Image_URL,
                      Current_selling_price, Supplier_ID, Category_ID, Container_number)
Values
('Notebook', 50, 'Small notebook',NULL, 10.00, 1, 1, 101),
('Pen Set', 30, 'Six blue pens',NULL, 15.00, 1, 1, 101),
('Mug', 20, 'White ceramic mug',NULL, 25.00, 2, 2, 102),
('Serving Tray', 8, 'Small serving tray',NULL, 40.00, 2, 2, 102),
('LED Light', 0, 'White LED light',NULL, 40.00, 3, 3, 201),
('Solar Light', 12, 'Outdoor solar light',NULL, 60.00, 3, 3, 201),
('Vanilla Candle', 25, 'Vanilla scented candle',NULL, 20.00, 4, 4, 202),
('Rose Candle', 0, 'Rose scented candle',NULL, 20.00, 4, 4, 202);

-- Purchase IDs will be 1 through 6.
Insert into Purchases (Supplier_ID, Payment_method, Purchase_date, Payment_due_date)
Values
(1, 'Cash', '20261001', '20261001'),
(2, 'Bank Transfer', '20261002', '20261009'),
(3, 'Cash', '20261003', '20261003'),
(4, 'Bank Transfer', '20261004', '20261011'),
(1, 'Bank Transfer', '20261015', '20261022'),
(2, 'Cash', '20261016', '20261016');

Insert into Purchase_details (Purchase_ID, Product_ID, Unite_purchased_price, Quantity_pruchases)
Values
(1, 1, 5.00, 50),
(1, 2, 7.00, 40),
(2, 3, 12.00, 25),
(2, 4, 20.00, 15),
(3, 5, 20.00, 10),
(3, 6, 30.00, 20),
(4, 7, 8.00, 35),
(4, 8, 8.00, 10),
(5, 1, 4.50, 30),
(5, 2, 6.50, 20),
(6, 3, 11.00, 15);

-- Customer IDs will be 1 through 6.
Insert into Customers (Customer_name, Address)
Values
('Ali Hassan', 'Bucharest'),
('Maria Popescu', 'Cluj'),
('Adam Samir', 'Brasov'),
('Nour Ahmed', 'Bucharest'),
('Radu Marin', 'Timisoara'),
('Sofia Stan', 'Constanta');

Insert into Phone_number (Customer_ID, Phone)
Values
(1, '0700000001'),
(1, '0700000002'),
(2, '0700000003'),
(3, '0700000004'),
(4, '0700000005'),
(4, '0700000006'),
(5, '0700000007'),
(6, '0700000008');

-- Order IDs will be 1 through 8.
-- Customer 6 has no orders.
Insert into Orders (Customer_ID, Order_date, Payment_method, Delivery_method, Order_status)
Values
(1, '20261101', 'Card', 'Home', 'Delivered'),
(2, '20261102', 'Card', 'Locker', 'Delivered'),
(1, '20261103', 'Bank Transfer', 'Home', 'Pending Payment'),
(3, '20261104', 'Card', 'Home', 'Delivered'),
(4, '20261105', 'Card', 'Locker', 'Shipped'),
(2, '20261106', 'Card', 'Home', 'Processing'),
(5, '20261107', 'Bank Transfer', 'Home', 'Pending Payment'),
(4, '20261108', 'Card', 'Home', 'Delivered');


-- Unit_selling_price is before tax.
-- Tax_rate 21.00 means 21%.
Insert into Order_details (Order_ID, Product_ID, Tax_rate, Unit_selling_price, Product_quantity)
Values
(1, 1, 21.00, 10.00, 2),
(1, 3, 21.00, 25.00, 1),
(2, 2, 21.00, 15.00, 2),
(2, 7, 21.00, 20.00, 1),
(3, 1, 21.00, 10.00, 3),
(4, 4, 21.00, 40.00, 1),
(4, 6, 21.00, 60.00, 1),
(5, 3, 21.00, 25.00, 2),
(5, 7, 21.00, 20.00, 2),
(6, 2, 21.00, 15.00, 3),
(6, 4, 21.00, 40.00, 1),
(7, 6, 21.00, 60.00, 2),
(8, 1, 21.00, 9.00, 5),
(8, 7, 21.00, 20.00, 1);


-- Insert one invoice for each order.
Insert into Invoice (Order_ID, Series, Payment_due_date, Customer_details,
                     Seller_details, Invoice_number, Currency, Issue_date)
Values
(1, 'ABS', '20261101', 'Ali Hassan, Bucharest','ABASIM BUSINESS', 1001, 'RON', '20261101'),
(2, 'ABS', '20261102', 'Maria Popescu, Cluj','ABASIM BUSINESS', 1002, 'RON', '20261102'),
(3, 'ABS', '20261110', 'Ali Hassan, Bucharest','ABASIM BUSINESS', 1003, 'RON', '20261103'),
(4, 'ABS', '20261104', 'Adam Samir, Brasov','ABASIM BUSINESS', 1004, 'RON', '20261104'),
(5, 'ABS', '20261105', 'Nour Ahmed, Bucharest','ABASIM BUSINESS', 1005, 'RON', '20261105'),
(6, 'ABS', '20261106', 'Maria Popescu, Cluj','ABASIM BUSINESS', 1006, 'RON', '20261106'),
(7, 'ABS', '20261114', 'Radu Marin, Timisoara','ABASIM BUSINESS', 1007, 'RON', '20261107'),
(8, 'ABS', '20261108', 'Nour Ahmed, Bucharest','ABASIM BUSINESS', 1008, 'RON', '20261108');

-- Insert full payments including 21% tax.
-- Orders 3 and 7 are unpaid.
Insert into Payment (Order_ID, Amount_paid, Payment_method, Payment_date)
Values
(1, 54.45, 'Card', '20261101'),
(2, 60.50, 'Card', '20261102'),
(4, 121.00, 'Card', '20261104'),
(5, 108.90, 'Card', '20261105'),
(6, 102.85, 'Card', '20261106'),
(8, 78.65, 'Card', '20261108');


Insert into Shipping_company (Company_ID, Company_name)
Values
(1, 'Courier A'),
(2, 'Courier B'),
(3, 'Courier C');

-- Orders 3, 6 and 7 have no shipments.
-- Courier C has no shipments.
Insert into Shipment (Company_ID, Order_ID, Tracking_number, Shipping_date,
                      Locker_location, Delivery_date, Shipment_status)
Values
(1, 1, 'AWB001', '20261102',NULL, '20261104', 'Delivered'),
(2, 2, 'AWB002', '20261103','Cluj Central Locker', '20261105', 'Delivered'),
(1, 4, 'AWB004', '20261105',NULL, '20261107', 'Delivered'),
(2, 5, 'AWB005', '20261106','Bucharest Central Locker', NULL, 'In Transit'),
(1, 8, 'AWB008', '20261109',NULL, '20261111', 'Delivered');

/* ------------- DQL ------------- */

--- All products with their category names

Select p.Product_name , 
       p.current_selling_price , 
       c.category_name 
       from products p
Inner join Categories c 
       on c.Category_ID = p.Category_ID
Order by Category_name , 
         Current_selling_price desc

--- Categories with most sales revenue

Select c.category_name , 
       Sum(od.Product_quantity * od.Unit_selling_price) as Total_revenue_before_tax 
       from Categories c
Inner join products p 
       on c.Category_ID = p.Category_ID
Inner join Order_details od 
       on od.Product_ID = p.Product_ID
Inner join Orders o
on o.Order_ID = od.Order_ID 
Where o.order_status = 'Delivered'
Group by c.Category_ID ,
         c.Category_name
Order by Total_revenue_before_tax desc


--- Customers placed more than one order

Select count(o.order_id) as Order_count,
       c.Customer_id ,
       c.Customer_name 
       from Customers c
Inner join Orders o 
       on c.Customer_ID = o.Customer_ID
Group by c.Customer_id ,
       c.Customer_name
Having count(o.order_id) > 1
Order by count(o.order_id) desc

--- prodcts never been ordered

Select p.Product_id ,
       p.product_name ,
       p.Stock_quantity , 
       p.current_selling_price
       from Products p
left join order_details od
       on p.Product_ID = od.Product_ID
Where od.Product_ID is null
Order by p.Stock_quantity desc

--- Top 3 prodcuts with most renveue

Select top 3  p.product_id ,
              p.product_name ,
              sum(od.Product_quantity * od.Unit_selling_price) as total_revneue_before_tax,
              sum(od.Product_quantity) as Total_quantity_sold
              from Products p
Inner join Order_details od
              on od.Product_ID = p.Product_ID
Inner join orders o
              on o.Order_ID = od.Order_ID
Where o.Order_status = 'Delivered'
Group by p.product_id ,
         p.product_name 
Order by  total_revneue_before_tax desc

--- orders that still unpaid and how much is due for each

Select o.Order_id , 
       c.customer_name , 
       o.order_date ,
       sum(od.Product_quantity * od.unit_selling_price * (1 + od.tax_rate /100))as total_order_amount
       from Customers c
Inner join Orders o 
       on o.Customer_ID = c.Customer_ID
Inner join Order_details od
       on od.Order_ID = o.Order_ID
left join Payment p
       on p.Order_ID = o.Order_id
Where p.Order_ID is null
Group by o.Order_id , 
         c.customer_name , 
         o.order_date 
Order by total_order_amount desc

--- Customers with most sales revenue

Select c.customer_id ,
       c.customer_name ,
       count(distinct o.order_id) as number_of_deliverd_orders ,
       sum(od.Product_quantity * od.unit_selling_price) as total_renveue_before_tax
       from Customers c
Inner join orders o
       on o.Customer_ID = c.Customer_ID
Inner join Order_details od
       on od.Order_ID = o.Order_ID
Where Order_status = 'Delivered'
Group by c.customer_id , 
         c.customer_name
Order by total_renveue_before_tax desc

--- Money spent on purchasing goods from each supplier

Select s.supplier_id ,
       s.company_name , 
       count(distinct pu.purchase_id) as number_of_purchases ,
       sum(pu.Unite_purchased_price * pu.Quantity_pruchases ) as Total_purchase_value 
       from Suppliers s
Inner join Purchases p
       on p.Supplier_ID = s.Supplier_ID
Inner join Purchase_details pu
       on pu.Purchase_ID = p.Purchase_ID
Group by s.supplier_id , 
         s.company_name
Having sum(pu.Unite_purchased_price * pu.Quantity_pruchases ) > 500
Order by Total_purchase_value desc

--- Available stock worth in each warehouse

Select w.Warehouse_number , 
       w.Warehouse_location , 
       count(distinct p.product_id) as Number_different_products , 
       sum(p.stock_quantity * p.current_selling_price) as Total_stock_value
       from Products p
Inner join Containers c
       on c.Container_number = p.Container_number
Inner join Warehouse w
       on w.Warehouse_number = c.Warehouse_number
Where p.Stock_quantity > 0
Group by w.Warehouse_number , 
         w.Warehouse_location
Order by Total_stock_value desc

--- Shpping companies that deliver orders faster

Select sc.company_name,
       count(s.shipment_id) as number_of_delivered_shipment,
       Avg(1.0 * DATEDIFF(DAY, Shipping_date, Delivery_date)) as Average_delivery_time_in_days
       from Shipment s
Inner join Shipping_company sc
       on sc.Company_ID = s.Company_ID
Inner join orders o
       on o.Order_ID = s.Order_ID
Where s.Shipment_status = 'Delivered'
Group by sc.company_name , sc.Company_ID
Order by Average_delivery_time_in_days asc

---- Which products need restocking?

Select product_name ,Stock_quantity ,
       case
       when Stock_quantity = 0 then 'Out of stock'
       when Stock_quantity between 1 and 10 then 'low stock'
       else 'Available'
       end as Stock_status
       from products 
Order by Stock_quantity asc

--- Which delivery method generates more sales revenue — Home or Locker?

Select o.Delivery_method , count(distinct o.Order_ID) as number_of_delivered_orders,
       sum(od.Product_quantity * od.unit_selling_price) as total_revenue_before_tax
       from Orders o
inner join Order_details od
       on o.Order_ID = od.Order_ID
Where o.Order_status = 'Delivered'
Group by o.Delivery_method
Order by total_revenue_before_tax desc

--- How do sales revenue and order volume vary by day ?

Select o.order_date,count(distinct o.order_id) as number_of_delivered_orders,
       sum(od.Product_quantity * od.unit_selling_price) as total_revenue_before_tax
       from Orders o
inner join Order_details od
       on o.Order_ID = od.Order_ID
Where o.Order_status = 'Delivered'
Group by o.order_date
Order by o.order_date asc

--- How many products fall into each stock status?

Select count(distinct product_id) as number_of_products , case
       when stock_quantity = 0 then 'out of stock'
       when stock_quantity between 1 and 10 then 'Low stock'
       else 'Available'
       end as stock_status
       from products 
Group by case
       when stock_quantity = 0 then 'out of stock'
       when stock_quantity between 1 and 10 then 'Low stock'
       else 'Available'
       end
Order by  number_of_products desc

--- Show daily sales revenue and the running total of revenue for delivered orders.

With CTE_sales as (
     Select o.order_date , 
     sum(od.product_quantity * od.Unit_selling_price) as total_revenue
     From orders o
Inner join Order_details od
     On o.Order_ID = od.Order_ID
Where order_status = 'Delivered'
Group by Order_date)

Select order_date , 
       total_revenue ,
       Sum(total_revenue) over (
       Order by order_date
       Rows between unbounded preceding and current row )
       as running_totoal
from CTE_sales
order by order_date

--- Ranking products by their total sales revenue before tax from delivered orders, highest first.

With CTE_Total_revenue as (
     Select distinct
           p.product_id,
           p.product_name,
           Sum(od.product_quantity * od.unit_selling_price) 
           over(partition by p.product_id) as total_revenue 
           from Order_details od
Inner join Products p 
      On p.Product_ID = od.Product_ID
Inner join Orders o
      On o.Order_ID = od.Order_ID
Where Order_status = 'Delivered' )

Select product_id,
       product_name ,
       total_revenue ,
       DENSE_RANK() over(order by total_revenue desc) as ranking
       From CTE_Total_revenue
Order by ranking , product_id

--- Showing each product’s percentage contribution to total sales revenue before tax from delivered orders.

With CTE_percentage as (
     Select distinct 
            p.product_id ,
            p.product_name ,
            Sum(od.product_quantity * od.unit_selling_price)
            over(partition by p.product_id) as total_revenue
            From Products p
Inner join Order_details od
     On od.Product_ID = p.Product_ID
Inner join Orders o 
     On o.Order_ID = od.Order_ID
Where Order_status = 'Delivered' )

Select product_id,
       Product_name,
       total_revenue,
       total_revenue * 100 / sum(total_revenue) over() as per_revenue
       From CTE_percentage
Order by per_revenue desc  

--- Ranking customers by their total spending before tax on delivered orders

With CTE_rank_customers as (
     Select Distinct
            c.customer_id ,
            c.customer_name , 
            Sum(od.product_quantity * od.unit_selling_price) 
            over (partition by c.customer_id) as total_spending
            From Customers c
Inner join orders o
      On o.customer_id = c.Customer_ID
Inner join Order_details od
      ON od.Order_ID = o.Order_ID
Where Order_status = 'Delivered' )

Select customer_id,
       customer_name,
       total_spending,
       DENSE_RANK() over (order by total_spending desc) as ranking
       From CTE_rank_customers
Order by ranking , Customer_id

--- Finding the product with the highest sales revenue before tax in each category,

With CTE_Highest_products as (  
     Select distinct
            c.Category_ID ,
            c.Category_name,
            p.product_name ,
            p.product_id ,
            Sum(od.product_quantity * od.unit_selling_price) 
            over(partition by p.product_id) as total_revenue
            from Order_details od
Inner join Orders o 
     On o.Order_ID = od.Order_ID
Inner join Products p
     On od.Product_ID = p.Product_ID
Inner join Categories c
     On c.Category_ID = p.Category_ID
Where Order_status = 'Delivered' ) ,

Ranked_products as (
       Select * , 
       DENSE_RANK () over (
       Partition by category_id
       order by total_revenue desc) as Ranking
       From CTE_Highest_products )

Select Category_name , 
       Category_id ,
       Product_id,
       Product_name,
       total_revenue ,
       Ranking 
       From Ranked_products
Where Ranking = 1
Order by Category_name , product_id

/* ------------- DML ------------- */

--- Filling the missing values

Update Products set
Image_URL = 'No image available'
Where Image_URL is null

--- The company received 10 additional units of “Serving Tray”.

Update Products set 
Stock_quantity =  stock_quantity + 10
Where product_id = 4

Select product_id , product_name , stock_quantity from Products
where product_id = 4

--- The company is offering a 10% discount on all Kitchenware products.

Update Products set 
Current_selling_price = Current_selling_price - (Current_selling_price * .1)
Where category_id = 2

Select product_name , current_selling_price from products
Where Category_ID = 2

--- A new customer has registered.

Insert into Customers 
values
('Salam Adel' , 'Bucharest')

Select customer_id , Customer_name, Address from Customers
Where customer_name = 'Salam Adel'

--- A customer wants to add a second phone number.

insert into Phone_number
values
('0700000099','2')

Select Phone from Phone_number
Where Customer_ID = 2

--- Customer with Customer_ID = 2 no longer uses the phone number '0700000099'.

Delete from Phone_number
Where Customer_ID = 2 and Phone = '0700000099'

Select phone from Phone_number
Where Customer_ID = 2

--- The company is increasing prices by 5% for all products supplied by “Office Supply”.

Update p set 
Current_selling_price = Current_selling_price + (Current_selling_price * .05) from Products p
inner join suppliers s
      on p.Supplier_ID = s.Supplier_ID
where Company_name = 'Office Supply'

Select product_name , current_selling_price from Products p
inner join Suppliers s
      on p.Supplier_ID = s.Supplier_ID
Where company_name = 'Office Supply'

--- A test customer account needs to be removed (respect the foriegn key)

Insert into Customers 
Values
('Test Customers','Test Address')

Insert into Phone_number
Values
('0700000088','8')

Delete from Phone_number
Where Customer_ID = 8

delete from Customers
Where Customer_ID = 8

--- Removing the unused shipping company “Courier C” (First ,check whether it has any shipments or not)

Select sc.company_name ,
       Count(s.Shipment_ID) AS Number_of_shipments
From Shipping_company sc
LEFT JOIN Shipment s
    On s.Company_ID = sc.Company_ID
Where sc.Company_name = 'Courier C'
Group by sc.Company_ID, sc.Company_name

Delete From Shipping_company
Where Company_ID = 3

--- Updating order statuses based on delivered shipments.

update o set 
o.order_status = 'Delivered' from Orders o
inner join Shipment s
      on s.Order_ID = o.Order_ID
Where s.Shipment_status = 'Delivered' and o.Order_status <> 'Delivered'

Select
    o.Order_ID,
    o.Order_status,
    s.Shipment_status
    from Orders o
Inner join Shipment s
    On s.Order_ID = o.Order_ID;

--- The company will increase prices by 10% for products stored in the Bucharest warehouse.

Update p set
current_selling_price = current_selling_price + (current_selling_price *.1) from products p
Inner join containers c
on c.container_number = p.container_number
Inner join warehouse w
on c.warehouse_number = w.warehouse_number
Where warehouse_location = 'Bucharest'

Select product_name , current_selling_price from products p
Inner join containers c
on c.container_number = p.container_number
Inner join warehouse w
on c.warehouse_number = w.warehouse_number
Where warehouse_location = 'Bucharest'

--- The company has hired two new sales employees.
Insert into Employees values
('Mona Ali','Bucharest',4200,'Egyption','Sales'),
('Vlad Stan','Cluj',4300,'Romanina','Sales')

Select * from Employees
Where Job_Title = 'Sales'
Order by Salary desc

--- The company is adjusting employee salaries based on job title.

Update employees set salary = case
                when job_title = 'Sales' then salary + (salary * .1)
                When job_title ='Warehouse Assistant' then salary + (salary *.05)
                else salary
                end;

Select name , job_title , salary from employees
Order by salary desc

--- Removing all phone numbers belonging to customers who live in “Cluj”.

Delete p from Phone_number p
Inner join Customers c
on c.Customer_ID = p.Customer_ID
Where address = 'Cluj'

Select * from Customers
Where address = 'Cluj'

/* ------------- DCL ------------- */

--- Creating a database user without login

Create user ReportUser without login

--- Granting ReportUser permission to read data from Products using GRANT.

Grant select on products to ReportUser;

--- Test the permission

Execute as user = 'ReportUser'
Select * from products
Revert;
Go

--- Denying permission

Deny delete on products to ReportUser

--- Revoking permission

Revoke select on products from ReportUser

--- Removing the explicit denial

Revoke delete on products from ReportUser 
-- Removing a DENY does not automatically grant permission.
-- The user must have that permission granted directly or through another source, such as a database role.

--- Granting multiple permissions

Grant select , update on products to ReportUser

--- Granting permission on one column

Revoke update on products from ReportUser;
Grant update on products (Stock_quantity) to ReportUser

--- Testing column permissions

Execute as user = 'ReportUser'
Update Products set
Stock_quantity = Stock_quantity + 1 ,
Current_selling_price = 99
Where Product_ID = 1
Go 

Revert  -- Updating the selling price will be denied

--- Createing a database role

Create role ReportingRole;

--- Assigning permissions to the role

Grant select on orders to ReportingRole
Alter role ReportingRole add member ReportUser

--- Testing the role’s permission

Execute as user = 'ReportUser'
Select * from Orders
Revert

--- Removing role membership

Alter role ReportingRole drop member ReportUser

--- Denying versus role permissions

Alter role ReportingRole add member ReportUser
Deny select on orders to ReportUser

GO

Execute as user = 'ReportUser'
Select * from Orders
Revert  
-- For this table-level SELECT permission,
-- the user’s direct DENY overrides the role’s GRANT, so reading Orders will be denied.

/* ------------- TCL ------------- */

--- Rolling back a change

Begin transaction
Update Products set 
Stock_quantity = Stock_quantity + 5
Where Product_ID = 1

Select * from Products
Where Product_ID = 1

Rollback 

Select * from products 
Where Product_ID = 1

--- Commiting a change

Begin transaction 
Update Products set
Stock_quantity = Stock_quantity + 10
Where Product_ID = 2

Commit

Select * from Products
Where product_ID = 2

 --- Using a savepoint

Begin transaction
Update Products set 
Stock_quantity = Stock_quantity + 5
Where Product_ID = 1

Save transaction afterupdate;

Update Products set 
Current_selling_price = Current_selling_price + 10
Where Product_ID = 1

ROLLBACK transaction afterupdate;
Commit
Go

--- Saving two related changes together

Begin transaction 
Insert into Payment values
(3,36.30,'Bank transfer','20261110')
Update Orders set 
Order_status = 'Processing'
Where Order_ID = 3
Commit

---

Begin transaction
Update Products set 
Stock_quantity = Stock_quantity - 2 
Where Product_ID = 1
Update Products set 
Stock_quantity = Stock_quantity - 3
Where Product_ID = 2
Select Stock_quantity from Products
Where Product_ID in (1,2)
Rollback
Select Stock_quantity from Products
Where Product_ID in (1,2)

--- Handling an error

Begin Try
      Begin transaction 
      Update Products set
      Stock_quantity = Stock_quantity + 5
      Where Product_ID = 1
      Insert into Phone_number values
      ('0700000066',-1)
      Commit
End Try

Begin catch
      If @@TRANCOUNT > 0 
         Rollback transaction
      Select ERROR_MESSAGE() as error_message
End catch

--- Saving a customer and phone number together

Begin Try
      Begin transaction
      Insert into Customers values
      ('Nadia Samir','Brasov')
      Declare @customerID int
      Set @customerID = SCOPE_IDENTITY()
      Insert into Phone_number values
      ('0700000055',@customerID)
      Commit transaction
End Try

Begin catch
      If @@TRANCOUNT > 0
      Rollback transaction
      Select ERROR_MESSAGE() as error_message
End catch

--- Keeping one change and undo another

Begin Try
      Begin Transaction 
      Update Products set
      Stock_quantity = Stock_quantity + 10
      Where Product_ID = 2
      Save transaction afterstock
      Update Products set
      Current_selling_price = Current_selling_price - 5
      Where Product_ID = 2
      Rollback transaction afterstock
      Commit transaction
End Try

Begin catch
      If @@TRANCOUNT > 0
      Rollback transaction
      Select ERROR_MESSAGE() as error_message
End catch

---------*--------*--------*--------*----------*----------