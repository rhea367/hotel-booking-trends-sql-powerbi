# Data source and attribution

## Original source

Hotel Booking Demand dataset on [Kaggle](https://www.kaggle.com/datasets/jessemostipak/hotel-booking-demand). The dataset is commonly attributed to Nuno Antonio, Ana de Almeida, and Luis Nunes, *Hotel booking demand datasets*, Data in Brief (2019).

The original data article states that the data is supplied with the paper and that the article is open access under the [Creative Commons Attribution 4.0 International license (CC BY 4.0)](https://creativecommons.org/licenses/by/4.0/). Cite the authors and paper when reusing the dataset: Antonio, N., de Almeida, A., & Nunes, L. (2019). “Hotel booking demand datasets.” *Data in Brief*, 22, 41–49. https://doi.org/10.1016/j.dib.2018.11.126.

## Local copy

`hotel_bookings.csv` was downloaded from the Kaggle dataset endpoint. The Kaggle page above is the canonical dataset reference for this project.

## Dataset contents

The file has 119,390 records and 32 columns describing booking timing, hotel type, guests, market segment, reservation outcome, lead time, length of stay, and ADR. It does not contain direct customer names. The source has missing values, including 112,593 in `company`, 16,340 in `agent`, 488 in `country`, and 4 in `children`.

This project uses the data for educational analysis and includes attribution to the original authors and publication. The Kaggle page is the download source; the attribution and license are based on the original open-access data article. The GitHub repository credited in the README was used only as a general workflow reference; this project's SQL and report design are separate work.


The original Kaggle download is preserved as `hotel_bookings_kaggle_original.csv`. The working `hotel_bookings.csv` normalizes the four `NA` tokens in `children` to blank values for Power BI numeric typing; no records are removed.
