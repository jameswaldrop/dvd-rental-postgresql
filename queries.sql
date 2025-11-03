-- Top 10 Most Rented Movies
SELECT
    film_title,
    total_rentals
FROM summary_rentals
ORDER BY total_rentals DESC
LIMIT 10;
