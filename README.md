# BookMyShow Ticket Booking and Showtime Fill Analysis

## Overview

This is a learning portfolio project by Arijit Majumder, MBA Data Analytics graduate and fresher Data Analyst.
Industry: Entertainment ticketing. Primary tool: MySQL SQL. Dashboard font: Gill Sans style humanist sans.

Business question: Which event types fill shows early and which depend on last hour bookings?

## Data honesty note

The dataset is clearly labelled realistic synthetic data generated for learning.
It is not internal company data and it does not claim any real company performance.
Every insight below was computed from the included cleaned CSV with 3,300 records.

## Dashboard

![Dashboard](dashboard.png)

The dashboard uses a company inspired colour theme, KPI cards, a category bar chart,
a monthly trend, an outcome rate chart and a scatter view. It is not a plain white template.

## Key insights

| Metric | Value | Business meaning |
|---|---|---|
| Records analysed | 3,300 | Enough rows to compare categories and months with stable averages |
| Total ticket value inr | 93.39 lakh INR | Overall scale of the analysed activity |
| Average ticket value inr | 2,830 INR | Typical value before skew is considered |
| Median ticket value inr | 2,698 INR | Midpoint record, useful beside the mean |
| Average seats booked | 5.5 | Operating level of the secondary driver |
| Show Filled Above 70Pct rate | 45.4% | Share of records reaching the tracked outcome |
| Top category | Workshops | Largest contributor at 20.9% of total value |
| Top segment | Two Days Before | Largest segment at 26.1% of total value |
| Peak month | August 2025 | Highest monthly total at 8.84 lakh INR |
| Correlation, value with secondary metric | 0.39 | Direction and strength of association, not causation |
| Average rating | 4.00 out of 5 | Experience quality signal in the synthetic records |

## Category summary

| Event Type | Records | Total value | Outcome rate |
|---|---|---|---|
| Workshops | 509 | 19.48 lakh INR | 52.3% |
| Sports Events | 518 | 18.55 lakh INR | 43.6% |
| Plays | 495 | 15.64 lakh INR | 46.7% |
| Movies | 780 | 14.73 lakh INR | 42.3% |
| Concerts | 486 | 13.01 lakh INR | 45.1% |
| Standup Comedy | 512 | 11.99 lakh INR | 44.1% |

## Segment summary

| Booking Window | Records | Total value | Outcome rate |
|---|---|---|---|
| Two Days Before | 864 | 24.33 lakh INR | 43.8% |
| Last Hour | 840 | 24.13 lakh INR | 48.0% |
| Same Day | 831 | 23.07 lakh INR | 43.8% |
| Advance Week | 765 | 21.86 lakh INR | 46.1% |

## Process, step by step

1. Framed the business question before touching the data, so every chart answers a decision.
2. Generated clearly labelled synthetic records with a fixed random seed for reproducibility.
3. Checked missing values, duplicates, date range and numeric ranges after generation.
4. Standardised category and segment labels so grouping does not split the same label twice.
5. Created the cleaned CSV with one row per record and typed columns for ticket_value_inr, seats_booked and show_filled_above_70pct.
6. Aggregated by event_type to compare volume, total value, average value and outcome rate together.
7. Aggregated by booking_window to see whether segment mix explains category differences.
8. Built a monthly trend to separate steady movement from one month spikes.
9. Compared mean with median to spot skew from large records.
10. Measured correlation between ticket_value_inr and seats_booked and treated it as association, not proof of cause.
11. Ranked categories and segments so recommendations start where impact is largest.
12. Designed the dashboard with KPI cards first, then category, trend, outcome and scatter views.
13. Used Gill Sans style humanist sans on the dashboard so this project has its own visual identity.
14. Wrote findings only from numbers computed in the included data file.
15. Added limitations and a short interview explanation so the work can be defended honestly.

## Findings and recommendations

### Finding 1: Workshops leads on total value

It contributes 19.48 lakh INR, which is 20.9% of the total across 3,300 records.

Recommendation: Protect the drivers behind this category first, because small percentage gains here move the overall number most.

### Finding 2: Workshops has the strongest outcome rate

Its show filled above 70pct rate is 52.3%, against 42.3% for Movies.

Recommendation: Study what differs in process, mix and timing before copying the playbook to weaker categories.

### Finding 3: Two Days Before is the largest segment

It accounts for 26.1% of total value.

Recommendation: Segment level targets should reflect this weight instead of treating every segment as equal.

### Finding 4: Peak month was August 2025

Monthly value reached 8.84 lakh INR in that month.

Recommendation: Check whether seasonality, campaigns or supply explain the peak before forecasting it forward.

### Finding 5: Average value sits above the median

Mean is 2,830 INR and median is 2,698 INR, so larger records pull the average up.

Recommendation: Report median beside mean in reviews so a few large records do not hide the typical experience.

### Finding 6: Secondary metric moves with value, correlation 0.39

Average seats booked is 5.5 across the dataset.

Recommendation: Treat this as association only. Test changes on a small cohort before claiming cause and effect.

### Finding 7: Overall outcome rate is 45.4%

Average rating is 4.00 out of 5 in the synthetic records.

Recommendation: Set the next improvement target from the best category rate, then track weekly with the same definition.

## Files

| File | Purpose |
|---|---|
| README.md | Project file described in the run section |
| dashboard.png | Project file described in the run section |
| data/bookmyshow_ticket_booking_sql_cleaned.csv | Project file described in the run section |
| linkedin_draft.md | Project file described in the run section |
| sql_queries.sql | Project file described in the run section |
| analysis.db | Project file described in the run section |
| results/ | Project file described in the run section |

## How to run or recreate

1. Open the cleaned CSV in the data folder and confirm the column names.
2. Recreate the KPI cards from the key insights table definitions.
3. Build the category bar chart, monthly trend, outcome rate chart and scatter view in that order.
4. Apply the colour theme and the Gill Sans style humanist sans font family used on dashboard.png.
5. For SQL files, load the CSV into a table named records and run queries in order.
6. For Excel files, start on the Summary sheet, then inspect Data and Formulas Used.
7. For the Docker project, run docker compose up from the project folder, then open localhost port 8501.
8. Containers were not claimed as run during creation. The compose file is provided for local verification.

## Skills demonstrated

1. Business question framing for entertainment ticketing analytics.
2. Data cleaning and typed CSV preparation.
3. Aggregation by category, segment and month.
4. KPI definition with mean, median, share and outcome rate.
5. Correlation reading with honest causation limits.
6. Dashboard storytelling with colour, hierarchy and a distinct font.
7. Tool specific work in MySQL SQL.
8. Recommendation writing tied to computed evidence.

## What I learned

1. Averages need medians beside them when large records skew the mean.
2. Category rank changes when volume, value and outcome rate are read together.
3. Monthly peaks need a seasonality check before they become forecasts.
4. A dashboard reads faster when KPI cards answer scale before charts explain mix.
5. Honest synthetic data labelling keeps a learning portfolio credible in interviews.

## Limitations

1. Synthetic data cannot prove real customer or company behaviour.
2. No cost, margin or competitor data is included, so profit conclusions are out of scope.
3. Correlation in this file does not establish cause and effect.
4. Category effects were built into generation, so real data may rank categories differently.
5. The next version should use a public dataset with a cited source and refresh the findings.

## Sixty second interview explanation

I built this entertainment ticketing project to answer one question: Which event types fill shows early and which depend on last hour bookings?
I prepared 3,300 clearly labelled synthetic records, cleaned them into one typed table,
then compared category, segment and monthly views. The headline result is that
Workshops contributes 20.9% of total value, while
Workshops reaches a 52.3% outcome rate.
I used MySQL SQL for the analysis layer and designed the dashboard in Gill Sans style humanist sans
so the story is readable in under a minute. My recommendation is to protect the
leading category, learn from the best outcome rate, and test changes on a small
cohort before scaling, because correlation here is not proof of causation.

## Author

Arijit Majumder, fresher Data Analyst. Strongest tools: Power BI, Advanced Excel and SQL.
