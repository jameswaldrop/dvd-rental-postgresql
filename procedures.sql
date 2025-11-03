CREATE OR REPLACE PROCEDURE refresh_rentals_data()
LANGUAGE plpgsql
AS $$
BEGIN
    -- Step 1: Clear existing data
    TRUNCATE TABLE summary_rentals CASCADE;
    TRUNCATE TABLE detailed_rentals CASCADE;

    -- Step 2: Populate detailed_rentals
    INSERT INTO detailed_rentals (
        rental_id,
        rental_date,
        rental_month,
        film_title,
        customer_id,
        return_date
    )
    SELECT
        r.rental_id,
        r.rental_date,
        get_rental_month(r.rental_date) AS rental_month,
        f.title AS film_title,
        r.customer_id,
        r.return_date
    FROM rental r
    JOIN inventory i ON r.inventory_id = i.inventory_id
    JOIN film f ON i.film_id = f.film_id;

    -- Step 3: Populate summary_rentals
    INSERT INTO summary_rentals (film_title, total_rentals)
    SELECT film_title, COUNT(*) AS total_rentals
    FROM detailed_rentals
    GROUP BY film_title;

END;
$$;
