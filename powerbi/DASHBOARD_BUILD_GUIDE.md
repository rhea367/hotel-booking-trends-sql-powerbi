# Power BI report guide

The saved report is `Hotel_Booking_Trends.pbix`. It imports `data/hotel_bookings.csv` directly so the report opens without a running MySQL server. The SQL scripts separately stage, clean, validate, analyze, and expose a reporting view for MySQL.

## Report pages

### Page 1 - Overview

- KPI cards: total bookings, no-show bookings, and cancellation rate.
- Column chart: canceled bookings by hotel type.
- Slicer: market segment.

### Page 2 - Segment analysis

- Column chart: cancellation rate by market segment.

## Measures in the PBIX

```DAX
Total Bookings = COUNTROWS('hotel_bookings')

Canceled Bookings =
CALCULATE(
    COUNTROWS('hotel_bookings'),
    'hotel_bookings'[reservation_status] = "Canceled"
)

No-Show Bookings =
CALCULATE(
    COUNTROWS('hotel_bookings'),
    'hotel_bookings'[reservation_status] = "No-Show"
)

Checked-Out Bookings =
CALCULATE(
    COUNTROWS('hotel_bookings'),
    'hotel_bookings'[reservation_status] = "Check-Out"
)

Cancellation Rate = DIVIDE([Canceled Bookings], [Total Bookings], 0)

Average Lead Time = AVERAGE('hotel_bookings'[lead_time])

Average ADR = AVERAGE('hotel_bookings'[adr])
```

The report formats `Cancellation Rate` as a percentage. This rate uses only `reservation_status = "Canceled"`; no-shows are a separate outcome. ADR is an average daily rate, not total booking revenue.

## Data note

The Kaggle source has four `NA` entries in `children`. In the packaged report-ready `data/hotel_bookings.csv`, these are normalized to blank/missing values; the untouched source is preserved as `hotel_bookings_kaggle_original.csv`. Refresh the PBIX after opening to reload the corrected file. The SQL load also maps blank, literal `NULL`, and `NA` children values to SQL NULL.

The historical data is observational. Describe differences as patterns in this sample, not as causes or current forecasts.
