-- BookMyShow Ticket Booking and Showtime Fill Analysis
-- Dialect: SQLite syntax shown, portable to MySQL with date functions adjusted.

-- 01_total_by_event_type
SELECT event_type, COUNT(*) AS records, ROUND(SUM(ticket_value_inr),2) AS total_value, ROUND(AVG(ticket_value_inr),2) AS avg_value FROM records GROUP BY event_type ORDER BY total_value DESC;

-- 02_flag_rate_by_event_type
SELECT event_type, ROUND(AVG(show_filled_above_70pct)*100,2) AS flag_rate_pct FROM records GROUP BY event_type ORDER BY flag_rate_pct DESC;

-- 03_total_by_booking_window
SELECT booking_window, COUNT(*) AS records, ROUND(SUM(ticket_value_inr),2) AS total_value FROM records GROUP BY booking_window ORDER BY total_value DESC;

-- 04_monthly_trend
SELECT substr(date,1,7) AS month, COUNT(*) AS records, ROUND(SUM(ticket_value_inr),2) AS total_value, ROUND(AVG(show_filled_above_70pct)*100,2) AS flag_rate_pct FROM records GROUP BY month ORDER BY month;

-- 05_rank_event_type
SELECT event_type, ROUND(SUM(ticket_value_inr),2) AS total_value, RANK() OVER (ORDER BY SUM(ticket_value_inr) DESC) AS value_rank FROM records GROUP BY event_type;

-- 06_secondary_bands
SELECT CASE WHEN seats_booked < 4.6 THEN 'Low' WHEN seats_booked < 6.3 THEN 'Mid' ELSE 'High' END AS band, COUNT(*) AS records, ROUND(AVG(show_filled_above_70pct)*100,2) AS flag_rate_pct, ROUND(AVG(ticket_value_inr),2) AS avg_value FROM records GROUP BY band;

