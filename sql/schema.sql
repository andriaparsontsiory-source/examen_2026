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

CREATE TABLE daily_assignments (
    id INT PRIMARY KEY,
    work_date DATE NOT NULL,
    driver_id INT NOT NULL,
    tractor_id INT NOT NULL,
    FOREIGN KEY (driver_id) REFERENCES drivers(id),
    FOREIGN KEY (tractor_id) REFERENCES tractors(id),
    UNIQUE (work_date, driver_id),
    UNIQUE (work_date, tractor_id)
);

CREATE TABLE interventions (
    id INT PRIMARY KEY,
    assignment_id INT,
    parcel_id INT,
    start_time TIME,
    end_time TIME,
    revenue INT,
    fuel INT,
    FOREIGN KEY (assignment_id) REFERENCES daily_assignments(id),
    FOREIGN KEY (parcel_id) REFERENCES parcels(id)
);

CREATE TABLE tractor_breakdowns (
    id INT PRIMARY KEY,
    tractor_id INT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    reason VARCHAR(255),
    FOREIGN KEY (tractor_id) REFERENCES tractors(id)
);

CREATE TABLE salary_rates (
    id INT PRIMARY KEY,
    start_date DATE UNIQUE,
    rate_below_minimum INT,
    rate_at_or_above_minimum INT
);

CREATE TABLE salary_history (
    id INT PRIMARY KEY,
    assignment_id INT UNIQUE,
    receipts_total INT,
    minimum_daily_revenue INT,
    applied_rate INT,
    salary_amount INT,
    FOREIGN KEY (assignment_id) REFERENCES daily_assignments(id)
);