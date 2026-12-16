CREATE TABLE tractors (
    id INT PRIMARY KEY,
    registration VARCHAR(20) UNIQUE,
    model VARCHAR(80),
    minimum_daily_revenue INT
);
