# Project notes

## Scope

This is a compact descriptive SQL and Power BI project. It summarizes booking activity, reservation outcomes, and differences across hotel types and booking segments.

## Data decisions

- Keep the raw table unchanged.
- Use `reservation_status` to distinguish canceled, checked-out, and no-show bookings, while retaining the source `is_canceled` flag.
- In this dataset, `is_canceled = 1` includes `No-Show` records as well as `Canceled` records. Calculate cancellation rate using `reservation_status = 'Canceled'`; report no-shows separately.
- Keep missing segment and country values visible in the quality checks instead of silently assigning a category.
- Do not remove identical-looking rows automatically because the source does not provide a reservation identifier.
- Use ADR as the supplied average daily rate. Do not present it as total revenue.

## Initial observations from the included source data

These values were independently calculated from the Kaggle CSV during project setup; rerun the SQL after importing the data to verify them in MySQL.

- The file contains 119,390 rows. `reservation_status` shows 75,166 `Check-Out`, 43,017 `Canceled`, and 1,207 `No-Show` records.
- Cancellation status is 40.57% for City Hotel records and 27.04% for Resort Hotel records. This is an observed difference, not an explanation of why it occurs.
- Missing values are concentrated in `company` (112,593) and `agent` (16,340); `country` has 488 missing values and `children` has 4.
- There are 180 rows with zero total guests and one row with a negative ADR. The SQL quality checks surface these for review without deleting them.

## Interview explanation (after completing the work)

“I used the public Hotel Booking Demand dataset to practice an end-to-end SQL-to-Power-BI workflow. I created checks for data quality, wrote queries to compare booking activity and outcomes over time and by segment, then built a dashboard so those patterns could be explored interactively. The dataset is historical and observational, so I describe the results as patterns rather than causal effects.”

Update this explanation with the actual queries, measures, and findings you complete.
