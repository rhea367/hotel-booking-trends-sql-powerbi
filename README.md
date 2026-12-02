# Hotel Booking Trends

A SQL and Power BI portfolio project for exploring hotel booking activity over time and comparing patterns by hotel type and booking segment.

## Project question

How does booking activity vary over time, between the two hotel types, and across booking segments?

This is a descriptive analysis. It reports patterns in the sample data and does not claim that any observed factor caused a booking outcome.

## Dataset

- **Dataset:** Hotel Booking Demand
- **Source:** [Kaggle - Hotel Booking Demand](https://www.kaggle.com/datasets/jessemostipak/hotel-booking-demand)
- **Coverage:** 119,390 reservation records for a city hotel and a resort hotel, with 32 fields.
- The dataset contains booking dates, guest counts, booking segments, reservation status, lead time, stay length, and average daily rate (ADR).
- The sample is observational and historical. It does not represent a current hotel's live operations.

The report-ready CSV is `data/hotel_bookings.csv`; four source `NA` tokens in `children` are represented as blank/missing values. The untouched Kaggle download is preserved as `data/hotel_bookings_kaggle_original.csv`. See `data/DATA_SOURCES.md` for source and attribution.

## Tools

- **MySQL 8** for staging, cleaning, validation, analysis queries, and a reporting view.
- **Power BI Desktop** for the saved interactive report in `powerbi/Hotel_Booking_Trends.pbix`.
- The saved report imports the local CSV directly, so it opens without a running MySQL server. The included CSV now normalizes four `children = NA` values to blanks; refresh the PBIX on open to load those corrected values. The SQL view is also available as a reporting-ready route for a MySQL connection.

No Python is part of the portfolio workflow.

## Project structure

```text
hotel-booking-trends-sql-powerbi/
├── data/
│   ├── hotel_bookings.csv
│   ├── hotel_bookings_kaggle_original.csv
│   └── DATA_SOURCES.md
├── docs/
│   └── PROJECT_NOTES.md
├── powerbi/
│   ├── Hotel_Booking_Trends.pbix
│   └── DASHBOARD_BUILD_GUIDE.md
├── sql/
│   ├── 01_create_tables.sql
│   ├── 02_clean_and_load.sql
│   ├── 03_data_quality_checks.sql
│   ├── 04_analysis_queries.sql
│   └── 05_power_bi_view.sql
└── README.md
```

## Run the SQL work

1. Open MySQL Workbench and connect to your local MySQL 8 server.
2. Run `sql/01_create_tables.sql`.
3. Import `data/hotel_bookings.csv` into `hotel_booking_analytics.hotel_bookings_raw` using **Table Data Import Wizard**. Select comma as the delimiter, double quote as the text qualifier, and use the first row as column names. Keep the imported source values as text.
4. Run `sql/02_clean_and_load.sql`. It converts text values into typed columns, maps literal `NULL` tokens to SQL `NULL`, and reloads only the derived table. The raw staging table is preserved.
5. Run `sql/03_data_quality_checks.sql` and inspect the results before interpreting metrics.
6. Run `sql/04_analysis_queries.sql` to explore the project questions.
7. Run `sql/05_power_bi_view.sql` to create the reporting view.
8. The included PBIX imports the CSV directly. To use the SQL reporting view instead, connect Power BI Desktop to MySQL and select `vw_booking_dashboard`; the view has the fields needed for the measures and visuals in `powerbi/DASHBOARD_BUILD_GUIDE.md`.

The SQL cleanup script truncates and rebuilds only the derived `hotel_bookings` table when rerun. The imported raw rows are preserved. Data quality checks surface missing or unusual values for review.

## Analysis questions

- How do reservation counts and cancellation rates change by arrival month?
- How do outcomes differ between city and resort hotels?
- How do booking segments compare on volume, cancellation rate, and average lead time?
- How does lead time group with reservation outcomes?
- How do stay length and ADR vary by hotel type and season?
- How do repeat-guest bookings compare with first-time bookings?

## Measurement notes

- **Cancellation rate** is records with `reservation_status = 'Canceled'` divided by all reservations in the selected group. `No-Show` is reported separately.
- **ADR** is the dataset's average daily rate field. It is shown as a rate, not as total booking revenue.
- A reservation has no unique booking ID in the provided file. Duplicate-looking rows therefore need investigation; they are not automatically removed.
- In this file, `is_canceled = 1` covers both `Canceled` and `No-Show` outcomes. Use `reservation_status` to report those outcomes separately; the reporting view does this.

## GitHub reference

The repository [Amoulas55/hotel-bookings-powerbi](https://github.com/Amoulas55/hotel-bookings-powerbi) was used as a reference for the general SQL-to-Power-BI workflow and the kinds of booking questions a report can explore. The SQL scripts and project framing here were written separately. Dataset credit remains with the Kaggle source above.

## Resume use

The SQL workflow was run with MySQL 8.0.46 and validated at 119,390 loaded rows. The checks preserve four missing children values as SQL NULL; the reporting view `vw_booking_dashboard` was created. Cancellation rate is 36.03% when only `reservation_status = 'Canceled'` is counted; no-shows are separate. The PBIX is saved; refresh it after opening so it reloads the corrected local CSV.
