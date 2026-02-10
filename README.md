# Car Sales Database - CS50 SQL Final Project

## Project Overview
This project is a relational database designed to manage a **Car Sales Management System**. It was created as the final project for **CS50’s Introduction to Databases with SQL** from Harvard University.

The database aims to organize and track vehicle inventory, customer details, sales transactions, and dealership staff. It ensures data integrity and provides an efficient structure for querying sales performance and inventory status.

## Database Schema
The database consists of the following main entities and relationships:
* **Vehicles:** Stores details such as make, model, year, price, and fuel type.
* **Customers:** Keeps track of buyer information.
* **Employees:** Information about sales representatives.
* **Sales:** Records the link between a vehicle, a customer, and the employee who made the sale, including the date and final price.

## Features & Implementation
* **Normalization:** The database is designed in 3NF (Third Normal Form) to reduce data redundancy.
* **Views:** Pre-defined views for "Active Listings" and "Monthly Sales Reports."
* **Indexes:** Optimized queries for searching vehicles by brand and price range.
* **Triggers:** (Optional: If you used any) Automated updates for vehicle status when a sale is completed.

## Files
* `schema.sql`: Contains the `CREATE TABLE`, `CREATE INDEX`, and `CREATE VIEW` statements.
* `queries.sql`: Includes sample queries used to test the database and generate reports.
* `diagram.png`: Visual representation of the Entity-Relationship (ER) diagram.

## Usage
To set up the database, you can use the SQLite CLI:
1. Clone the repository.
2. Run the schema file:
   ```bash
   sqlite3 car_sales.db < schema.sql
