USE hotel_booking_analytics;

CREATE OR REPLACE VIEW vw_booking_dashboard AS
SELECT
    hotel,
    is_canceled,
    CASE
        WHEN reservation_status = 'Canceled' THEN 'Canceled'
        WHEN reservation_status = 'No-Show' THEN 'No-Show'
        WHEN reservation_status = 'Check-Out' THEN 'Checked Out'
        ELSE reservation_status
    END AS booking_outcome,
    reservation_status,
    arrival_date_year,
    MONTH(STR_TO_DATE(arrival_date_month, '%M')) AS arrival_month_num,
    arrival_date_month,
    STR_TO_DATE(
        CONCAT(
            arrival_date_year, '-',
            LPAD(MONTH(STR_TO_DATE(arrival_date_month, '%M')), 2, '0'), '-',
            LPAD(arrival_date_day_of_month, 2, '0')
        ),
        '%Y-%m-%d'
    ) AS arrival_date,
    market_segment,
    distribution_channel,
    customer_type,
    is_repeated_guest,
    CASE
        WHEN lead_time < 7 THEN '0-6 days'
        WHEN lead_time < 30 THEN '7-29 days'
        WHEN lead_time < 90 THEN '30-89 days'
        WHEN lead_time < 180 THEN '90-179 days'
        ELSE '180+ days'
    END AS lead_time_band,
    lead_time,
    stays_in_weekend_nights + stays_in_week_nights AS stay_nights,
    COALESCE(adults, 0) + COALESCE(children, 0) + COALESCE(babies, 0) AS guest_count,
    adr,
    total_of_special_requests,
    reserved_room_type,
    assigned_room_type,
    country
FROM hotel_bookings;
