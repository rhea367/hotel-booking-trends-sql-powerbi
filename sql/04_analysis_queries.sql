USE hotel_booking_analytics;

-- 1. Overall reservation outcomes.
SELECT
    reservation_status,
    COUNT(*) AS bookings,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS share_of_bookings_pct
FROM hotel_bookings
GROUP BY reservation_status
ORDER BY bookings DESC;

-- 2. Monthly arrival volume and cancellation rate.
WITH monthly AS (
    SELECT
        arrival_date_year,
        MONTH(STR_TO_DATE(arrival_date_month, '%M')) AS arrival_month_num,
        COUNT(*) AS bookings,
        SUM(reservation_status = 'Canceled') AS canceled_bookings,
        SUM(reservation_status = 'No-Show') AS no_show_bookings
    FROM hotel_bookings
    GROUP BY arrival_date_year, MONTH(STR_TO_DATE(arrival_date_month, '%M'))
)
SELECT
    arrival_date_year,
    arrival_month_num,
    bookings,
    canceled_bookings,
    no_show_bookings,
    ROUND(100.0 * canceled_bookings / NULLIF(bookings, 0), 2) AS cancellation_rate_pct
FROM monthly
ORDER BY arrival_date_year, arrival_month_num;

-- 3. Compare outcome mix between the two hotel types.
SELECT
    hotel,
    COUNT(*) AS bookings,
    SUM(reservation_status = 'Canceled') AS canceled_bookings,
    SUM(reservation_status = 'No-Show') AS no_show_bookings,
    SUM(reservation_status = 'Check-Out') AS checked_out_bookings,
    ROUND(100.0 * SUM(reservation_status = 'Canceled') / NULLIF(COUNT(*), 0), 2) AS cancellation_rate_pct,
    ROUND(AVG(lead_time), 1) AS avg_lead_time_days
FROM hotel_bookings
GROUP BY hotel
ORDER BY bookings DESC;

-- 4. Booking segments: volume, outcome rate, lead time, and ADR.
SELECT
    market_segment,
    COUNT(*) AS bookings,
    ROUND(100.0 * SUM(reservation_status = 'Canceled') / NULLIF(COUNT(*), 0), 2) AS cancellation_rate_pct,
    ROUND(AVG(lead_time), 1) AS avg_lead_time_days,
    ROUND(AVG(adr), 2) AS avg_adr
FROM hotel_bookings
GROUP BY market_segment
ORDER BY bookings DESC;

-- 5. Lead-time bands. This is a descriptive comparison, not a causal claim.
SELECT
    CASE
        WHEN lead_time < 7 THEN '0-6 days'
        WHEN lead_time < 30 THEN '7-29 days'
        WHEN lead_time < 90 THEN '30-89 days'
        WHEN lead_time < 180 THEN '90-179 days'
        ELSE '180+ days'
    END AS lead_time_band,
    COUNT(*) AS bookings,
    ROUND(100.0 * SUM(reservation_status = 'Canceled') / NULLIF(COUNT(*), 0), 2) AS cancellation_rate_pct
FROM hotel_bookings
GROUP BY lead_time_band
ORDER BY MIN(lead_time);

-- 6. Average daily rate by hotel and arrival season.
SELECT
    hotel,
    arrival_date_month,
    COUNT(*) AS bookings,
    ROUND(AVG(adr), 2) AS avg_adr
FROM hotel_bookings
GROUP BY hotel, arrival_date_month
ORDER BY hotel, MONTH(STR_TO_DATE(arrival_date_month, '%M'));

-- 7. Stay length by hotel type and reservation outcome.
SELECT
    hotel,
    reservation_status,
    COUNT(*) AS bookings,
    ROUND(AVG(stays_in_weekend_nights + stays_in_week_nights), 2) AS avg_stay_nights
FROM hotel_bookings
GROUP BY hotel, reservation_status
ORDER BY hotel, bookings DESC;

-- 8. First-time versus repeat-guest booking mix.
SELECT
    CASE WHEN is_repeated_guest = 1 THEN 'Repeat guest' ELSE 'First-time guest' END AS guest_group,
    COUNT(*) AS bookings,
    ROUND(100.0 * SUM(reservation_status = 'Canceled') / NULLIF(COUNT(*), 0), 2) AS cancellation_rate_pct,
    ROUND(AVG(lead_time), 1) AS avg_lead_time_days,
    ROUND(AVG(total_of_special_requests), 2) AS avg_special_requests
FROM hotel_bookings
GROUP BY guest_group
ORDER BY bookings DESC;

-- 9. Rank the top five market segments by booking count.
WITH segment_counts AS (
    SELECT market_segment, COUNT(*) AS bookings
    FROM hotel_bookings
    GROUP BY market_segment
), ranked AS (
    SELECT
        market_segment,
        bookings,
        DENSE_RANK() OVER (ORDER BY bookings DESC) AS segment_rank
    FROM segment_counts
)
SELECT market_segment, bookings, segment_rank
FROM ranked
WHERE segment_rank <= 5
ORDER BY segment_rank, market_segment;

-- 10. Country-level booking volume for records with a country value.
SELECT country, COUNT(*) AS bookings
FROM hotel_bookings
WHERE country IS NOT NULL AND country <> ''
GROUP BY country
ORDER BY bookings DESC
LIMIT 15;
