# Data Digger: E-Commerce Database Project

A MySQL project that designs and manages a relational database for an online store. It covers table creation, sample data, CRUD operations, clauses, operators, aggregate functions, primary keys and foreign keys.

## Table of Contents

1. [Objective](#objective)
2. [Requirements](#requirements)
3. [How to Run](#how-to-run)
4. [Relationship Diagram](#relationship-diagram)
5. [Table Structure](#table-structure)
6. [Sample Data](#sample-data)
7. [Customers Queries](#customers-queries)
8. [Orders Queries](#orders-queries)
9. [Products Queries](#products-queries)
10. [OrderDetails Queries](#orderdetails-queries)
11. [Concepts Used](#concepts-used)
12. [Project Files](#project-files)
13. [Author](#author)

## Objective

To build a structured relational database for an E-Commerce Store and understand how SQL queries work on related tables.

## Requirements

- MySQL 8.0 or newer
- MySQL Workbench or the MySQL command line

## How to Run

**MySQL Workbench**

1. Open `data_digger.sql` using **File → Open SQL Script**.
2. Click **Execute** (⚡) to run the whole script.

**Command line**

```bash
mysql -u root -p < data_digger.sql
```

> **Warning:** the script drops any existing database named `data_digger` before creating it again.

## Relationship Diagram

![Relationship Diagram](er_diagram.png)

| Relationship | Type | Foreign Key |
|---|---|---|
| Customers → Orders | One to Many | `Orders.CustomerID` |
| Orders → OrderDetails | One to Many | `OrderDetails.OrderID` |
| Products → OrderDetails | One to Many | `OrderDetails.ProductID` |

## Table Structure

### 1. Customers

| Column | Data Type | Constraint | Description |
|---|---|---|---|
| CustomerID | INT | Primary Key, Auto Increment | Unique customer number |
| Name | VARCHAR(100) | Not Null | Customer name |
| Email | VARCHAR(100) | Not Null, Unique | Email address |
| Address | VARCHAR(255) | Not Null | Home address |

### 2. Products

| Column | Data Type | Constraint | Description |
|---|---|---|---|
| ProductID | INT | Primary Key, Auto Increment | Unique product number |
| ProductName | VARCHAR(100) | Not Null | Product name |
| Price | DECIMAL(10,2) | Not Null, greater than 0 | Price in ₹ |
| Stock | INT | Not Null, 0 or more | Units available |

### 3. Orders

| Column | Data Type | Constraint | Description |
|---|---|---|---|
| OrderID | INT | Primary Key, Auto Increment | Unique order number |
| CustomerID | INT | Foreign Key, Not Null | Customer who ordered |
| OrderDate | DATE | Not Null | Date of order |
| TotalAmount | DECIMAL(10,2) | Not Null | Order total in ₹ |

### 4. OrderDetails

| Column | Data Type | Constraint | Description |
|---|---|---|---|
| OrderDetailID | INT | Primary Key, Auto Increment | Unique detail number |
| OrderID | INT | Foreign Key, Not Null, On Delete Cascade | Related order |
| ProductID | INT | Foreign Key, Not Null | Product ordered |
| Quantity | INT | Not Null, greater than 0 | Number of units |
| SubTotal | DECIMAL(10,2) | Not Null | Line total in ₹ |

## Sample Data

### Customers

| ID | Name | Email | Address |
|---|---|---|---|
| 1 | Alice | alice@example.com | Adajan, Surat |
| 2 | Rahul Patel | rahul@example.com | Navrangpura, Ahmedabad |
| 3 | Priya Shah | priya@example.com | Alkapuri, Vadodara |
| 4 | Amit Desai | amit@example.com | Vesu, Surat |
| 5 | Neha Mehta | neha@example.com | Kalawad Road, Rajkot |
| 6 | Karan Joshi | karan@example.com | Andheri, Mumbai |

### Products

| ID | Product | Price (₹) | Stock |
|---|---|---|---|
| 1 | Wireless Mouse | 799 | 50 |
| 2 | Mechanical Keyboard | 2499 | 30 |
| 3 | USB-C Charger | 1199 | 40 |
| 4 | Headphones | 1999 | 25 |
| 5 | Laptop Stand | 1499 | 15 |
| 6 | Webcam | 2999 | 0 |
| 7 | Pen Drive | 449 | 100 |

### Orders

| OrderID | CustomerID | Order Date | Total (₹) |
|---|---|---|---|
| 101 | 1 | 5 days ago | 2797 |
| 102 | 2 | 12 days ago | 2499 |
| 103 | 3 | 20 days ago | 2798 |
| 104 | 1 | 45 days ago | 2998 |
| 105 | 4 | 60 days ago | 2146 |
| 106 | 5 | 2 days ago | 3500 |
| 107 | 2 | 8 days ago | 1199 |

### OrderDetails

| DetailID | OrderID | ProductID | Quantity | SubTotal (₹) |
|---|---|---|---|---|
| 1 | 101 | 1 | 2 | 1598 |
| 2 | 101 | 3 | 1 | 1199 |
| 3 | 102 | 2 | 1 | 2499 |
| 4 | 103 | 4 | 1 | 1999 |
| 5 | 103 | 1 | 1 | 799 |
| 6 | 104 | 5 | 2 | 2998 |
| 7 | 105 | 7 | 3 | 1347 |
| 8 | 105 | 1 | 1 | 799 |
| 9 | 106 | 4 | 2 | 3998 |
| 10 | 107 | 3 | 1 | 1199 |

## Customers Queries

**1. Retrieve all customer details**

```sql
SELECT * FROM Customers;
```
Result: all 6 customers.

**2. Update a customer's address**

```sql
UPDATE Customers
SET Address = 'Piplod, Surat'
WHERE CustomerID = 1;
```
Result: Alice's address changes to Piplod, Surat.

**3. Delete a customer using CustomerID**

```sql
DELETE FROM Customers
WHERE CustomerID = 6;
```
Result: Karan Joshi is removed. He has no orders, so the foreign key allows it.

**4. Display customers named 'Alice'**

```sql
SELECT * FROM Customers
WHERE Name = 'Alice';
```
Result: 1 customer (ID 1).

## Orders Queries

**1. Retrieve all orders of a specific customer**

```sql
SELECT * FROM Orders
WHERE CustomerID = 1;
```
Result: orders 101 and 104.

**2. Update an order's total amount**

```sql
UPDATE Orders
SET TotalAmount = 3998.00
WHERE OrderID = 106;
```
Result: order 106 changes from ₹3500 to ₹3998.

**3. Delete an order using OrderID**

```sql
DELETE FROM Orders
WHERE OrderID = 107;
```
Result: order 107 and its detail row are removed.

**4. Retrieve orders placed in the last 30 days**

```sql
SELECT * FROM Orders
WHERE OrderDate BETWEEN CURDATE() - INTERVAL 30 DAY AND CURDATE()
ORDER BY OrderDate DESC;
```
Result: orders 106, 101, 102 and 103.

**5. Highest, lowest and average order amount**

```sql
SELECT MAX(TotalAmount)           AS HighestOrder,
       MIN(TotalAmount)           AS LowestOrder,
       ROUND(AVG(TotalAmount), 2) AS AverageOrder
FROM Orders;
```

| HighestOrder | LowestOrder | AverageOrder |
|---|---|---|
| 3998.00 | 2146.00 | 2872.67 |

## Products Queries

**1. Sort products by price, highest first**

```sql
SELECT * FROM Products
ORDER BY Price DESC;
```
Result: Webcam is first and Pen Drive is last.

**2. Update the price of a product**

```sql
UPDATE Products
SET Price = 899.00
WHERE ProductID = 1;
```
Result: Wireless Mouse changes from ₹799 to ₹899.

**3. Delete out-of-stock products**

```sql
DELETE FROM Products
WHERE Stock = 0;
```
Result: Webcam is removed.

**4. Products priced between ₹500 and ₹2000**

```sql
SELECT * FROM Products
WHERE Price BETWEEN 500 AND 2000;
```
Result: Wireless Mouse, USB-C Charger, Headphones and Laptop Stand.

**5. Most expensive and cheapest price**

```sql
SELECT MAX(Price) AS MostExpensive,
       MIN(Price) AS Cheapest
FROM Products;
```

| MostExpensive | Cheapest |
|---|---|
| 2499.00 | 449.00 |

**6. Names of the most expensive and cheapest products**

```sql
SELECT ProductName, Price FROM Products
WHERE Price = (SELECT MAX(Price) FROM Products)
   OR Price = (SELECT MIN(Price) FROM Products);
```
Result: Mechanical Keyboard and Pen Drive.

## OrderDetails Queries

**1. All details of a specific order**

```sql
SELECT * FROM OrderDetails
WHERE OrderID = 101;
```
Result: 2 rows (Wireless Mouse and USB-C Charger).

**2. Total revenue using SUM()**

```sql
SELECT SUM(SubTotal) AS TotalRevenue
FROM OrderDetails;
```
Result: ₹17236.00

**3. Top 3 most ordered products**

```sql
SELECT p.ProductID, p.ProductName, SUM(od.Quantity) AS TotalQuantity
FROM OrderDetails od
JOIN Products p ON p.ProductID = od.ProductID
GROUP BY p.ProductID, p.ProductName
ORDER BY TotalQuantity DESC, p.ProductID
LIMIT 3;
```

| Product | TotalQuantity |
|---|---|
| Wireless Mouse | 4 |
| Headphones | 3 |
| Pen Drive | 3 |

**4. Count how many times a product was sold**

```sql
SELECT COUNT(*)      AS TimesSold,
       SUM(Quantity) AS UnitsSold
FROM OrderDetails
WHERE ProductID = 1;
```

| TimesSold | UnitsSold |
|---|---|
| 3 | 4 |

## Concepts Used

| Concept | Used For |
|---|---|
| `CREATE`, `DROP` | Creating and removing the database and tables |
| `INSERT`, `SELECT`, `UPDATE`, `DELETE` | CRUD operations |
| `WHERE`, `ORDER BY`, `GROUP BY`, `LIMIT` | Filtering, sorting and grouping |
| `BETWEEN`, `OR`, `=` | Operators |
| `SUM`, `AVG`, `MAX`, `MIN`, `COUNT` | Aggregate functions |
| `JOIN` | Combining related tables |
| Subquery | Finding the costliest and cheapest products |
| Primary and Foreign Keys | Linking tables and keeping data correct |

## Project Files

```
.
├── data_digger.sql   # Database, sample data and queries
├── er_diagram.png    # Relationship diagram
└── README.md         # Project documentation
``
