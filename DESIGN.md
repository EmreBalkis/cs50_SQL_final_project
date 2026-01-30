# Design Document

By Emre Balkış

Video overview: <[Final Project Video](https://youtu.be/cZd28OPFMRQ)>

## Scope

The database contains data from the last 20 years on the 20 countries with the largest economies, the cars produced by the 20 largest car manufacturers, and their sales. The purpose of the database is to enable the analysis of car sales over the last 20 years, draw various conclusions from this, and make predictions about the future.

The database contains the following:

* Information about car manufacturers
* Information about car models
* Information about car model sales in countries
* The database is aimed at manufacturers and countries.
Companies can develop strategies based on how much they sell in each country,
and countries can offer certain incentives.
* Those who are not car manufacturers and have no particular interest in this subject are outside the scope of the database.

## Functional Requirements

With this database, users can:

* Find out which countries companies sell more in,
* Which types of cars are sold more,
* In which countries are electric cars sold more?
* How many car manufacturers are based in a country?

## Representation

Entities have the following schema and are created using SQLite.

### Entities

The database includes the following entities:

#### Companies

The `companies` table includes:

* `id`, which specifies the company's unique identity as an `INTEGER`. A `PRIMARY KEY` constraint is applied to this column.
* `name`, which specifies the company's name as `TEXT`. The `UNIQUE` constraint has been applied to ensure that company names are unique.
* `country` which specifies the country where the company was established as `TEXT`.
* `year`, which specifies the year the company was founded as `NUMERIC`.
All columns in the `companies` table are required and hence have the `NOT NULL` constraint applied where a `PRIMARY KEY` or `FOREIGN KEY` constraint is not. To prevent the same value from being repeated in multiple rows, a `UNIQUE` constraint has been applied to the `name` column.

#### Cars

The `cars` table includes:

* `id`, which specifies the cars unique identity as an `INTEGER`. A `PRIMARY KEY` constraint is applied to this column.
* `comp_id`, which specifies the company's unique identity as an `INTEGER`. A `FOREIGN KEY` constraint referencing the `id` column in the `companies` table has been applied to this column.
* `model`, which specifies the model of the car as `TEXT`.
* `year`, which specifies The year the car was manufactured, specified as `NUMERIC`.
* `type` specifies the type of the car as `TEXT`. The vehicle may be internal combustion, electric, hybrid, or plug-in hybrid, and this is verified using `CHECK`.
All columns in the `cars` table are required and hence have the `NOT NULL` constraint applied where a `PRIMARY KEY` or `FOREIGN KEY` constraint is not. The `CHECK` constraint is used to verify whether the `type` column meets the desired conditions.

#### Sales

The `sales` table includes:

* `id`, which specifies the sales unique identity as an `INTEGER`. A `PRIMARY KEY` constraint is applied to this column.
* `comp_id`, which specifies the company's unique identity as an `INTEGER`. A `FOREIGN KEY` constraint referencing the `id` column in the `companies` table has been applied to this column.
* `car_id`, which specifies the unique ID of the car as an `INTEGER`. A `FOREIGN KEY` constraint referencing the `id` column in the `cars` table has been applied to this column.
* `country`, which specifies the country where the car was sold as `TEXT`.
* `num_of_sales`, which specifies how many of the specified car were sold in the specified country as an `INTEGER`.
All columns in the `sales` table are required, and hence should have the `NOT NULL` constraint applied. No other constraints are necessary.

### Relationships

The entity relationship diagram of the database is shown below.

![Diagram](diagram.png)

* A company must manufacture cars and can produce multiple models.
* A company is not required to make sales and can sell multiple cars to multiple countries.
* A car does not have to be sold and can be sold to multiple countries.

## Optimizations

### Indexes

The most common operation that can be performed on the `companies` table is to find out the name of a company. Therefore, an index is created on the `name` column of the `companies` table.
Since database users most commonly search the `cars` table using the `model`, `year`, and `type` columns, indexes are also created for these columns.
And other index created for the commonly used `country` and `num_of_sales` columns in the `sales` table.

### Views

To facilitate queries, a view named `car_sales` was created containing the most frequently used columns from the three tables in the database. It contains the `name` column from the `companies` table, the `model`, `year`, and `type` columns from the `cars` table, and the `country` and `num_of_sales` columns from the `sales` table.

### Triggers

The tables in the database are related to each other. For example, deleting a row from the `companies` table means that a company has been deleted from the database, so the data in other tables related to that company must also be deleted. To simplify and automate this, a trigger named `company_deletes` was created. Similarly, if a row is deleted from the `cars` table, this means that a model has been deleted, so the relevant rows in the `sales` table should also be deleted. For this purpose, a trigger named `car_deletes` was created.


## Limitations

* This database does not include all car companies, all countries, or a long range of years.
* It also does not include sales made by valid companies to some countries that are not included in the database.
