CREATE TABLE tractors (
    id INT PRIMARY KEY,
    registration VARCHAR(20) ,
    model VARCHAR(80),
    minimum_daily_revenue INT
);

CREATE TABLE drivers (
    id INT PRIMARY KEY,
    first_name VARCHAR(80) NOT NULL,
    last_name VARCHAR(80) NOT NULL
);

CREATE TABLE parcels (
    id INT PRIMARY KEY,
    name VARCHAR(120) NOT NULL,
    area_hectares FLOAT NOT NULL
);
