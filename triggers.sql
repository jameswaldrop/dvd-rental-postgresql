-- Function to update summary table
CREATE OR REPLACE FUNCTION update_summary_rentals()
RETURNS TRIGGER AS $$
BEGIN
    IF EXISTS (SELECT 1 FROM summary_rentals WHERE film_title = NEW.film_title) THEN
        UPDATE summary_rentals
        SET total_rentals = total_rentals + 1
        WHERE film_title = NEW.film_title;
    ELSE
        INSERT INTO summary_rentals (film_title, total_rentals)
        VALUES (NEW.film_title, 1);
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Trigger on detailed_rentals
CREATE TRIGGER trg_update_summary_rentals
AFTER INSERT
ON detailed_rentals
FOR EACH ROW
EXECUTE FUNCTION update_summary_rentals();
