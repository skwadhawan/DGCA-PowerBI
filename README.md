# IndiGo 6E & DGCA India Domestic Aviation Operations Dashboard

An executive, 3-page **Power BI** analytics dashboard modeling **24 months of DGCA-structured Indian domestic aviation data (2024–2025)** across **18 major Indian hubs** and **6 domestic carriers**. Built with a normalized **Star Schema**, **30+ custom DAX measures**, synced slicers, and a custom dark-mode JSON theme inspired by modern aviation ops centers.

---

## Key Metrics & Verified Findings (2024–2025)

* **Total Domestic Operated Flights:** `2,203,314` across 18 hubs
* **Total Domestic Passengers Carried:** `342.87M`
* **IndiGo (`6E`) Performance:**
  * **Domestic Market Share:** `65.9%`
  * **On-Time Performance (OTP %):** `81.8%` vs. `79.1%` industry average (`+2.7 pp` lead)
  * **Passenger Load Factor (PLF %):** `88.0%`
  * **Cancellation Rate:** `0.95%`
* **Seasonal Disruption Insights:**
  * **North India Winter Fog:** Delhi (`DEL`) OTP drops to **`66.5%`** in January.
  * **Coastal Monsoon:** Mumbai (`BOM`) OTP drops to **`71.0%`** in July.

---

## Dashboard Pages

### 1. Operations Overview
* **KPI Rail:** Operated Flights, Passengers (M), OTP %, PLF %, and Cancellation Rate %.
* **Monthly Trend Combo Chart:** Operated flights (columns) vs. OTP % (line) against the **85% DGCA benchmark target** (Jan 2024 – Dec 2025).
* **Airport Performance:** Top 8 hubs by flight volume + Coastal vs. Inland hub distribution donut.
* **India Flight Distribution Map:** Dark-styled Azure Map plotting all 18 hubs sized by operated flights and colored by region.

### 2. Hubs & Routes
* **Top 20 Domestic City-Pairs Table:** Flight volume, IndiGo route share, route PLF %, OTP %, and average one-way fare (INR) for corridors like `DEL-BOM`, `DEL-BLR`, and `BOM-BLR`.
* **Bottleneck Hub Scatter Plot:** Flight volume vs. OTP % to identify high-volume congestion hubs.
* **Regional Comparison:** Traffic and OTP breakdown across North, West, South, East, and Northeast India.

### 3. OTP & Delays
* **Delay Attribution Breakdown:** Categorized by DGCA causes (Reactionary / Late Incoming, ATC & Congestion, Weather, Technical, Operational).
* **Airport × Month OTP Heatmap Matrix:** Color-coded gradient highlighting seasonal winter fog and monsoon dips.
* **Competitor Benchmark:** Market share, OTP %, PLF %, cancellation rate, and average turnaround time across IndiGo (`6E`), Air India Group (`AI`), Akasa Air (`QP`), SpiceJet (`SG`), Alliance Air (`9I`), and Star Air (`S5`).

---

## Data Model (Star Schema)

* **Fact Tables:**
  * `Fact_Airport_Flights` — Monthly flight operations, OTP, PLF, cancellations, diversions, delay minutes, and turnaround times
  * `Fact_Delay_Causes` — Delay counts and minutes split by DGCA attribution category
  * `Fact_Route_Traffic` — Top 20 Indian domestic city-pairs, market share, and fares
* **Dimension Tables:**
  * `Dim_Date` — Monthly calendar with Indian Financial Year (`FY`) and operational seasons (`Winter / Fog`, `Summer Peak`, `Monsoon`, `Festive Peak`)
  * `Dim_Airlines` — 6 domestic carriers with carrier type and fleet metadata
  * `Dim_Airports` — 18 Indian airports with region, tier, Coastal/Inland tag, and latitude/longitude

*(Separating `Fact_Airport_Flights` and `Fact_Delay_Causes` prevents many-to-many fan-out and double-counting of passenger/seat totals.)*

---

## Repository Structure

```text
IndiGo-DGCA-Aviation-PowerBI-Analytics/
├── data/
│   ├── DGCA_India_Aviation_Master.xlsx    # Master workbook (all 6 tables)
│   ├── Dim_Date.csv
│   ├── Dim_Airlines.csv
│   ├── Dim_Airports.csv
│   ├── Fact_Airport_Flights.csv
│   ├── Fact_Delay_Causes.csv
│   └── Fact_Route_Traffic.csv
├── theme/
│   └── IndiGo_Dark_Aviation_Theme.json    # Custom dark navy/cyan/gold theme
├── backgrounds/
│   ├── Page1_Operations_Overview_1920x1080.png
│   ├── Page2_Hubs_and_Routes_1920x1080.png
│   └── Page3_Delays_and_Benchmark_1920x1080.png
├── dax/
│   └── DAX_Measures_Complete.dax          # 30+ organized DAX measures
├── power_query/
│   └── PowerQuery_M_DimDate.pq            # Dynamic M calendar script
└── screenshots/                           # Add exported dashboard PNGs here
