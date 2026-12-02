-- Normalize the staged CSV into typed columns for analysis.
-- This reloads only the derived table; the raw staging rows remain untouched.
USE hotel_booking_analytics;

TRUNCATE TABLE hotel_bookings;

INSERT INTO hotel_bookings (
    hotel, is_canceled, lead_time, arrival_date_year, arrival_date_month,
    arrival_date_week_number, arrival_date_day_of_month,
    stays_in_weekend_nights, stays_in_week_nights, adults, children, babies,
    meal, country, market_segment, distribution_channel, is_repeated_guest,
    previous_cancellations, previous_bookings_not_canceled, reserved_room_type,
    assigned_room_type, booking_changes, deposit_type, agent, company,
    days_in_waiting_list, customer_type, adr, required_car_parking_spaces,
    total_of_special_requests, reservation_status, reservation_status_date
)
SELECT
    NULLIF(NULLIF(TRIM(hotel), ''), 'NULL'),
    CAST(NULLIF(NULLIF(TRIM(is_canceled), ''), 'NULL') AS UNSIGNED),
    CAST(NULLIF(NULLIF(TRIM(lead_time), ''), 'NULL') AS SIGNED),
    CAST(NULLIF(NULLIF(TRIM(arrival_date_year), ''), 'NULL') AS UNSIGNED),
    NULLIF(NULLIF(TRIM(arrival_date_month), ''), 'NULL'),
    CAST(NULLIF(NULLIF(TRIM(arrival_date_week_number), ''), 'NULL') AS UNSIGNED),
    CAST(NULLIF(NULLIF(TRIM(arrival_date_day_of_month), ''), 'NULL') AS UNSIGNED),
    CAST(NULLIF(NULLIF(TRIM(stays_in_weekend_nights), ''), 'NULL') AS SIGNED),
    CAST(NULLIF(NULLIF(TRIM(stays_in_week_nights), ''), 'NULL') AS SIGNED),
    CAST(NULLIF(NULLIF(TRIM(adults), ''), 'NULL') AS UNSIGNED),
    CAST(NULLIF(NULLIF(NULLIF(TRIM(children), ''), 'NULL'), 'NA') AS DECIMAL(5,1)),
    CAST(NULLIF(NULLIF(TRIM(babies), ''), 'NULL') AS UNSIGNED),
    NULLIF(NULLIF(TRIM(meal), ''), 'NULL'),
    NULLIF(NULLIF(TRIM(country), ''), 'NULL'),
    NULLIF(NULLIF(TRIM(market_segment), ''), 'NULL'),
    NULLIF(NULLIF(TRIM(distribution_channel), ''), 'NULL'),
    CAST(NULLIF(NULLIF(TRIM(is_repeated_guest), ''), 'NULL') AS UNSIGNED),
    CAST(NULLIF(NULLIF(TRIM(previous_cancellations), ''), 'NULL') AS UNSIGNED),
    CAST(NULLIF(NULLIF(TRIM(previous_bookings_not_canceled), ''), 'NULL') AS UNSIGNED),
    NULLIF(NULLIF(TRIM(reserved_room_type), ''), 'NULL'),
    NULLIF(NULLIF(TRIM(assigned_room_type), ''), 'NULL'),
    CAST(NULLIF(NULLIF(TRIM(booking_changes), ''), 'NULL') AS SIGNED),
    NULLIF(NULLIF(TRIM(deposit_type), ''), 'NULL'),
    CAST(NULLIF(NULLIF(TRIM(agent), ''), 'NULL') AS DECIMAL(10,1)),
    CAST(NULLIF(NULLIF(TRIM(company), ''), 'NULL') AS DECIMAL(10,1)),
    CAST(NULLIF(NULLIF(TRIM(days_in_waiting_list), ''), 'NULL') AS UNSIGNED),
    NULLIF(NULLIF(TRIM(customer_type), ''), 'NULL'),
    CAST(NULLIF(NULLIF(TRIM(adr), ''), 'NULL') AS DECIMAL(12,2)),
    CAST(NULLIF(NULLIF(TRIM(required_car_parking_spaces), ''), 'NULL') AS UNSIGNED),
    CAST(NULLIF(NULLIF(TRIM(total_of_special_requests), ''), 'NULL') AS UNSIGNED),
    NULLIF(NULLIF(TRIM(reservation_status), ''), 'NULL'),
    STR_TO_DATE(NULLIF(NULLIF(TRIM(reservation_status_date), ''), 'NULL'), '%Y-%m-%d')
FROM hotel_bookings_raw;

