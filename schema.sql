-- Drop old report tables if they exist
DROP TABLE IF EXISTS detailed_rentals;
DROP TABLE IF EXISTS summary_rentals;

-- Create the detailed table
CREATE TABLE detailed_rentals (
    rental_id   INT PRIMARY KEY,
    rental_date TIMESTAMP,
    rental_month VARCHAR(50),
    film_title  VARCHAR(255),
    customer_id INT,
    return_date TIMESTAMP
);

-- Create the summary table
CREATE TABLE summary_rentals (
    film_title  VARCHAR(255),
    total_rentals INT
);
