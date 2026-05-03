-- Create the Superstore table
-- INSIGHT:
-- Establishes the initial schema for the Superstore dataset with optimized data types.

DROP TABLE IF EXISTS "Superstore";

CREATE TABLE "Superstore" (
    "Row ID" INTEGER PRIMARY KEY,
    "Order ID" TEXT,
    "Order Date" TEXT,  -- Initially TEXT to ensure successful import
    "Ship Date" TEXT,   -- Initially TEXT to ensure successful import
    "Ship Mode" TEXT,
    "Customer ID" TEXT,
    "Customer Name" TEXT,
    "Segment" TEXT,
    "Country" TEXT,
    "City" TEXT,
    "State" TEXT,
    "Postal Code" INTEGER,
    "Region" TEXT,
    "Product ID" TEXT,
    "Category" TEXT,
    "Sub-Category" TEXT,
    "Product Name" TEXT,
    "Sales" NUMERIC,
    "Quantity" INTEGER,
    "Discount" NUMERIC,
    "Profit" NUMERIC
);

-- CLEANING STEP:
-- Run these after importing your CSV data to convert strings to DATE types.
/*
ALTER TABLE "Superstore"
ALTER COLUMN "Order Date" TYPE DATE USING TO_DATE("Order Date", 'MM/DD/YYYY'),
ALTER COLUMN "Ship Date" TYPE DATE USING TO_DATE("Ship Date", 'MM/DD/YYYY');
*/