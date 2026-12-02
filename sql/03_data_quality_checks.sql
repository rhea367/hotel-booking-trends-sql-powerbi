USE hotel_booking_analytics;

-- 1. Confirm imported row count.
SELECT COUNT(*) AS booking_rows
FROM hotel_bookings;

-- 2. Check missing values in important analysis fields.
SELECT
    SUM(hotel IS NULL OR hotel = '') AS missing_hotel,
    SUM(arrival_date_month IS NULL OR arrival_date_month = '') AS missing_arrival_month,
    SUM(market_segment IS NULL OR market_segment = '') AS missing_market_segment,
    SUM(country IS NULL OR country = '') AS missing_country,
    SUM(adr IS NULL) AS missing_adr,
    SUM(reservation_status IS NULL OR reservation_status = '') AS missing_reservation_status
FROM hotel_bookings;

-- 3. Review reservation outcomes, including non-canceled no-shows.
SELECT reservation_status, is_canceled, COUNT(*) AS bookings
FROM hotel_bookings
GROUP BY reservation_status, is_canceled
ORDER BY bookings DESC;

-- In this source, is_canceled = 1 includes both Canceled and No-Show outcomes.
-- Use reservation_status = 'Canceled' for cancellation-rate reporting and
-- keep No-Show as a separate outcome.

-- 4. Surface unusual values for review; no rows are removed automatically.
SELECT
    SUM(adr < 0) AS negative_adr_rows,
    SUM(stays_in_weekend_nights < 0 OR stays_in_week_nights < 0) AS negative_stay_rows,
    SUM(COALESCE(adults, 0) + COALESCE(children, 0) + COALESCE(babies, 0) = 0) AS zero_guest_rows,
    SUM(is_canceled NOT IN (0, 1) OR is_canceled IS NULL) AS invalid_cancellation_flag_rows
FROM hotel_bookings;

-- 5. Inspect rows where reserved and assigned room types differ.
SELECT
    reserved_room_type,
    assigned_room_type,
    COUNT(*) AS bookings
FROM hotel_bookings
WHERE reserved_room_type <> assigned_room_type
GROUP BY reserved_room_type, assigned_room_type
ORDER BY bookings DESC;

-- The source file has no booking ID. Identical-looking rows cannot be safely
-- declared duplicates from these fields alone, so the project does not delete them.
