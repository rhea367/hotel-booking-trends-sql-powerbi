-- Hotel Booking Trends
-- Target: MySQL 8.x
-- Import the source CSV into the raw staging table, then run 02_clean_and_load.sql.

CREATE DATABASE IF NOT EXISTS hotel_booking_analytics;
USE hotel_booking_analytics;

-- Preserve source values as text so literal "NULL" tokens and blanks can be
-- normalized explicitly instead of relying on import-tool type inference.
CREATE TABLE IF NOT EXISTS hotel_bookings_raw (
    hotel                          VARCHAR(255),
    is_canceled                    VARCHAR(255),
    lead_time                      VARCHAR(255),
    arrival_date_year              VARCHAR(255),
    arrival_date_month             VARCHAR(255),
    arrival_date_week_number       VARCHAR(255),
    arrival_date_day_of_month      VARCHAR(255),
    stays_in_weekend_nights        VARCHAR(255),
    stays_in_week_nights           VARCHAR(255),
    adults                         VARCHAR(255),
    children                       VARCHAR(255),
    babies                         VARCHAR(255),
    meal                           VARCHAR(255),
    country                        VARCHAR(255),
    market_segment                 VARCHAR(255),
    distribution_channel           VARCHAR(255),
    is_repeated_guest              VARCHAR(255),
    previous_cancellations         VARCHAR(255),
    previous_bookings_not_canceled VARCHAR(255),
    reserved_room_type             VARCHAR(255),
    assigned_room_type             VARCHAR(255),
    booking_changes                VARCHAR(255),
    deposit_type                   VARCHAR(255),
    agent                          VARCHAR(255),
    company                        VARCHAR(255),
    days_in_waiting_list           VARCHAR(255),
    customer_type                  VARCHAR(255),
    adr                            VARCHAR(255),
    required_car_parking_spaces    VARCHAR(255),
    total_of_special_requests      VARCHAR(255),
    reservation_status             VARCHAR(255),
    reservation_status_date        VARCHAR(255)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS hotel_bookings (
    hotel                              VARCHAR(30),
    is_canceled                        TINYINT,
    lead_time                          INT,
    arrival_date_year                  SMALLINT,
    arrival_date_month                 VARCHAR(12),
    arrival_date_week_number           TINYINT,
    arrival_date_day_of_month          TINYINT,
    stays_in_weekend_nights            SMALLINT,
    stays_in_week_nights               SMALLINT,
    adults                             SMALLINT,
    children                           DECIMAL(5,1),
    babies                             SMALLINT,
    meal                               VARCHAR(12),
    country                            VARCHAR(8),
    market_segment                     VARCHAR(40),
    distribution_channel               VARCHAR(40),
    is_repeated_guest                  TINYINT,
    previous_cancellations             SMALLINT,
    previous_bookings_not_canceled     SMALLINT,
    reserved_room_type                 VARCHAR(12),
    assigned_room_type                 VARCHAR(12),
    booking_changes                    SMALLINT,
    deposit_type                       VARCHAR(30),
    agent                              DECIMAL(10,1),
    company                            DECIMAL(10,1),
    days_in_waiting_list               SMALLINT,
    customer_type                      VARCHAR(30),
    adr                                DECIMAL(12,2),
    required_car_parking_spaces        SMALLINT,
    total_of_special_requests          SMALLINT,
    reservation_status                VARCHAR(20),
    reservation_status_date            DATE
) ENGINE=InnoDB;
