-- Inserting sample data for 3 companies
INSERT INTO "companies" ("id", "name", "country", "year")
VALUES (1, "Toyota Group", "JP", 1937),
(2, "Volkswagen Group", "DE", 1937),
(3, "Hyundai-Kia Group", "KR", 1967),
(4, "Tesla", "US", 2003);


INSERT INTO "cars" ("id", "comp_id", "model", "year", "type")
VALUES (1, 1, "Corolla", 2024, "ICE"),
(2, 1, "RAV4", 2023, "HEV"),
(3, 1, "bZ4X", 2023, "EV"),
(4, 2, "Golf", 2024, "ICE"),
(5, 2, "Tiguan", 2023, "ICE"),
(6, 2, "ID.4", 2023, "EV"),
(7, 3, "Tucson", 2024, "ICE"),
(8, 3, "Ioniq 5", 2023, "EV"),
(9, 3, "Elantra", 2022, "ICE"),
(10, 4, "Model 3", 2024, "EV"),
(11, 4, "Model Y", 2025, "EV"),
(12, 4, "Model S", 2023, "EV");


INSERT INTO "sales" ("id", "comp_id", "car_id", "country", "num_of_sales")
VALUES (1, 1, 1, "US", 350000),
(2, 1, 2, "JP", 180000),
(3, 1, 3, "DE", 75000),
(4, 2, 4, "DE", 200000),
(5, 2, 5, "FR", 85000),
(6, 2, 6, "CN", 50000),
(7, 3, 7, "KR", 90000),
(8, 3, 8, "US", 80000),
(9, 3, 9, "NO", 30000),
(10, 4, 10, "US", 280000),
(11, 4, 10, "CN", 150000),
(12, 4, 11, "CN", 320000),
(13, 4, 12, "CN", 65000);


-- Find the top 5 countries with the highest sales in 2023
SELECT "country", SUM("num_of_sales") AS "Total Sales"
FROM "car_sales" WHERE "year" = 2023
GROUP BY "country" ORDER BY SUM("num_of_sales") DESC LIMIT 5;


-- Find out how many of each Tesla model were sold in China
SELECT "model", "num_of_sales" FROM "car_sales"
WHERE "name" = "Tesla" AND "country" = "CN"
ORDER BY "num_of_sales" DESC;


-- Find the best-selling internal combustion engine car in 2024
SELECT "model", "type", "num_of_sales" FROM "car_sales"
WHERE "num_of_sales" =
    (SELECT MAX("num_of_sales") FROM "car_sales"
    WHERE "year" = 2024 AND "type" = "ICE");


-- Updating Golf sales figures
UPDATE "sales" SET "num_of_sales" = 400000
WHERE "car_id" =
    (SELECT "id" FROM "cars" WHERE "model" = "Golf");


-- This query will also delete data related to Tesla from other tables
DELETE FROM "companies" WHERE "name" = "Tesla";


SELECT * FROM "car_sales";
