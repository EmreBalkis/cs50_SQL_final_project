-- Drop tables
DROP TABLE IF EXISTS "companies";
DROP TABLE IF EXISTS "cars";
DROP TABLE IF EXISTS "sales";


-- Drop triggers
DROP TRIGGER IF EXISTS "company_deletes";
DROP TRIGGER IF EXISTS "car_deletes";


-- Create tables
-- Represents car manufacturing companies
CREATE TABLE "companies"(
    "id" INTEGER,
    "name" TEXT NOT NULL UNIQUE,
    "country" TEXT NOT NULL,
    "year" NUMERIC NOT NULL,
    PRIMARY KEY("id")
);


-- Represents information about the cars produced
CREATE TABLE "cars"(
    "id" INTEGER,
    "comp_id" INTEGER,
    "model" TEXT NOT NULL,
    "year" NUMERIC NOT NULL,
    "type" TEXT NOT NULL CHECK("type" IN ("ICE", "EV", "HEV", "PHEV")),
    PRIMARY KEY("id"),
    FOREIGN KEY("comp_id") REFERENCES "companies"("id")
);


-- Represents the number of cars sold and the countries where they were sold
CREATE TABLE "sales"(
    "id" INTEGER,
    "comp_id" INTEGER,
    "car_id" INTEGER,
    "country" TEXT NOT NULL,
    "num_of_sales" INTEGER NOT NULL,
    PRIMARY KEY("id"),
    FOREIGN KEY("comp_id") REFERENCES "companies"("id"),
    FOREIGN KEY("car_id") REFERENCES "cars"("id")
);


-- Create indexes to speed common searches
CREATE INDEX "company_name" ON "companies"("name");
CREATE INDEX "car_model_type" ON "cars"("model", "type", "year");
CREATE INDEX "sales_details" ON "sales"("country", "num_of_sales");


-- A view to make it easier to select information about car sales
CREATE VIEW IF NOT EXISTS "car_sales" AS
SELECT "companies"."name", "cars"."model", "cars"."year" AS "year", "cars"."type",
"sales"."country" AS "country", "sales"."num_of_sales" AS "num_of_sales" FROM "cars"
JOIN "companies" ON "cars"."comp_id" = "companies"."id"
JOIN "sales" ON "cars"."id" = "sales"."car_id";


-- Create triggers to make deleting easier and ensure data consistency
-- If a row is deleted from the companies table, it also deletes the related rows from other tables.
CREATE TRIGGER "company_deletes"
AFTER DELETE ON "companies"
FOR EACH ROW
BEGIN
    DELETE FROM "cars" WHERE "cars"."comp_id" = OLD."id";
    DELETE FROM "sales" WHERE "sales"."comp_id" = OLD."id";
END;


-- If a row is deleted from the cars table, it also deletes the related rows from sales table.
CREATE TRIGGER "car_deletes"
AFTER DELETE ON "cars"
FOR EACH ROW
BEGIN
    DELETE FROM "sales" WHERE "sales"."car_id" = OLD."id";
END;
