# E-CommerceSystemDB
---
Project Overview
---

E-CommerceSystemDB is an SQL-based database designed for Global Gadgets, a digital retailer. The system manages customers, products, suppliers, orders, payments, reviews, and inventory, ensuring data consistency, referential integrity, and operational automation through T-SQL triggers, views, functions, and stored procedures.

The database was designed for a retailer that requires a scalable backend to track sales, manage inventory, monitor customer transactions, and automate stock adjustments when orders are shipped or previously shipped orders are cancelled.

Features
---

- **Customer Management**: Stores customer profiles, billing details, and login credentials with account deactivation tracking.
- **Supplier Management**: Records supplier company and contact details for product sourcing.
- **Product & Category Management**: Organizes products by category (Premium, Standard, Budget) and enforces valid pricing.
- **Order & Payment Tracking**: Handles customer orders, order details, and multiple payment transactions with status updates.
- **Inventory Control**: Automatically updates stock levels via triggers and prevents negative inventory.
- **Shipping Methods**: Normalized lookup for delivery types (Air Freight, Sea Freight, Land Freight, and Courier).
- **Reviews & Ratings**: Enables customers to rate and review their delivered orders, with a maximum of one review per order.
- **Stored Procedures & Functions**: Simplify tasks such as retrieving products by category, tracking customer orders, calculating customer sales, and analyzing customer ratings.
- **Triggers**: Automate inventory adjustments, monitor stock availability, and validate customer reviews.
- **Views**: Provide order summaries and delivered order counts by product category for reporting and analysis.

Database Schema
---

The database consists of 13 related tables that form the core functionality of the e-commerce system. Below is a visual representation of the database schema:

![Global Gadgets Entity Relationship Diagram](images/ERD-Diagram-SSMS.png)

### Key Tables

- **Customers**: Stores essential customer details such as name, date of birth, billing address, and preferred payment method.
- **CustomerAuth**: Contains authentication credentials (username and password) linked to each customer account.
- **Addresses**: Centralized table for storing reusable address data used by customers, suppliers, and orders.
- **Suppliers**: Stores supplier company and contact information, including addresses for shipping and correspondence.
- **ProductCategory**: Lookup table defining product tiers (Premium, Standard, Budget) to ensure consistent categorization.
- **Products**: Holds details of each product, including name, price, category, and supplier association.
- **Inventory**: Tracks product stock levels and last updated timestamps, automatically maintained during inventory adjustments.
- **Orders**: Manages customer orders with shipping addresses, shipping methods, order statuses, and order dates.
- **OrderDetails**: Links each order to its products, recording quantities and unit prices for detailed tracking.
- **Payments**: Records payment transactions with payment methods, amounts, and transaction statuses for each order.
- **PaymentMethod**: Lookup table defining valid payment types such as Credit Card, Debit Card, PayPal, and Bank Transfer.
- **ShippingMethod**: Lookup table for standardized delivery options like Air Freight, Sea Freight, Land Freight, and Courier.
- **Reviews**: Stores customer ratings and comments for delivered orders, ensuring that each order receives a maximum of one review.

### Installation and Usage
---

1. **Clone the Repository**:

```sh
git clone https://github.com/Giftedman1/Database-Design-and-Implementation-for-an-E-Commerce-System.git
```

2. **Create the Database**:

- Open SQL Server Management Studio (SSMS).
- Connect to your SQL Server instance.
- Navigate to the `SqlScripts/001-Create-Scripts/` folder.
- Execute the `000-DB-Create_Database.sql` script to create the GlobalGadgets database.

3. **Execute the SQL Scripts**:

Execute the table creation scripts in the following order to satisfy foreign key dependencies:

- Addresses, PaymentMethod, ShippingMethod, and ProductCategory.
- Customers and Suppliers.
- CustomerAuth and Products.
- Inventory and Orders.
- OrderDetails, Payments, and Reviews.

Once all tables have been created, execute the remaining scripts in the following order:

- Views
- Functions
- Stored Procedures
- Triggers

Ensure that all tables, relationships, constraints, indexes, views, functions, stored procedures, and triggers are correctly created.

### SQL Scripts
---

The repository includes SQL scripts for creating the database and its objects, including tables, relationships, constraints, indexes, views, stored procedures, functions, and triggers. These scripts are organized within the [SqlScripts](SqlScripts/) folder.

- **[001-Create-Scripts](SqlScripts/001-Create-Scripts/)**: Contains scripts for creating the database, tables, relationships, constraints, and indexes.
- **[002-Views](SqlScripts/002-Views/)**: Contains views for order summaries and category-level reporting.
- **[003-Functions](SqlScripts/003-Functions/)**: Contains scalar and table-valued functions for retrieving and calculating business information.
- **[004-Procedures](SqlScripts/004-Procedures/)**: Contains stored procedures for retrieving customer orders and monitoring daily order activity.
- **[005-Trigger](SqlScripts/005-Trigger/)**: Contains triggers for inventory management and customer review validation.

### Views
---

- **vw_OrderSummary**: Provides a summary of customer orders, including customer names, order dates, order statuses, and total order values calculated from product quantities and unit prices.
- **vw_DeliveredOrdersByCategory**: Returns the number of distinct delivered orders associated with each product category.

### Functions and Procedures
---

#### Scalar Functions

- **fn_GetCustomerAge**: Calculates the difference in calendar years between a customer's date of birth and the current date.
- **SF_Get_Average_Rating_By_Customer**: Returns the average rating given by a specific customer across their reviewed orders.
- **SF_Get_Total_Sales_By_Customer**: Returns the total value of successful payment transactions associated with a specific customer.

#### Table-Valued Functions

- **fn_GetProductsByCategory**: Returns a table of all products within a given category (e.g., Premium, Standard, Budget).

#### Stored Procedures

- **sp_OrdersPlacedToday**: Retrieves the number of orders placed on the current date, optionally filtered by order status.
- **sp_GetOrdersByCustomer**: Retrieves all orders placed by a specific customer, including order dates, order statuses, and total successful payments per order.

### Triggers
---

- **trg_PreventNegativeStock**: Ensures that product stock levels do not fall below zero during inventory updates.
- **trg_LowStockAlert**: Raises an alert when an inventory item reaches zero stock, prompting replenishment.
- **trg_UpdateInventoryOnOrderStatus**: Automatically deducts stock when orders are shipped and restores previously deducted quantities when shipped orders are cancelled, assuming the products have been returned to inventory. It also handles multiple order updates and prevents duplicate stock adjustments when the order status remains unchanged.
- **trg_ValidateOrderReview**: Validates customer ownership and delivery status to ensure that customers can only submit reviews for their own delivered orders.

### Future Enhancements
---

Potential improvements for this project that could add new features and flexibility:

- **Supplier Performance Tracking**: Measure supplier reliability based on delivery times and product quality.
- **Role-Based Access Control**: Implement roles and permissions for administrators, staff, and customers.
- **Returns and Refund Management**: Track returned products, refund transactions, and inventory restoration.
- **Inventory Reorder Management**: Introduce product-specific reorder levels and automated replenishment alerts.

#### License
---

This project is licensed under the [MIT License](LICENSE).

#### Contact
---

For any questions or suggestions, please contact qoozimjamiu21@gmail.com.
