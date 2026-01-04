-- For Web/E-commerce: MySQL, PostgreSQL, MongoDB (depends on data structure).
-- For AI/ML: Vector Databases (Pinecone, Milvus) or PostgreSQL with pgvector.
-- For Caching/Speed: Redis.
-- For Enterprise/BI: MS SQL Server, Oracle.


-- For Rapid Prototyping/Apps: Firebase, MongoDB.
-- For Caching/Sessions: Redis.
-- For Global Scale/Low Latency: Azure Cosmos DB, DynamoDB.
-- For Time-Series/IoT: InfluxDB, PostgreSQL (with TimescaleDB).
-- For Data Streams/Eventing: Kafka. 


-- Create database
CREATE DATABASE sales;



-- Create Table
-- USE sales;
CREATE TABLE stores
(
	store_id INT,
    store_name VARCHAR(200)
);



-- Insert Some Records
INSERT INTO stores(store_id)
VALUES
(3);



CREATE TABLE stores_new
(
	store_id INT UNIQUE,
    store_name VARCHAR(200) NOT NUll
);


-- Insert some data
INSERT INTO stores_new(store_id)
VALUES
(1, "store_xyz");



-- Drop and Truncate
-- TRUNCATE TABLE stores



-- ALTER
ALTER TABLE stores_new
RENAME COLUMN store_city to store_location;





