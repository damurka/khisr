# Dates and periods

How to write a day, a month, a quarter or "last year" so that DHIS2 understands it, and how to make many at once in R.

DHIS2 uses two ways to write time. Which one depends on the function.

| Function | Write | Example |
|---|---|---|
| [`get_analytics()`](../../reference/dhis2-analytics/get-analytics.md) and other totals, in `pe` | A period | `"202403"` |
| Anything with a `start_date` or `end_date` | A date | `"2024-03-20"` |
| [`get_events()`](../../reference/dhis2-tracker/get-events.md) and data about people | A date | `occurred_after = "2024-03-20"` |

## A fixed time

| Time | Write | Example |
|---|---|---|
| Day | `yyyyMMdd` | `20240315` is 15 March 2024 |
| Week | `yyyyWn` | `2024W10` is week 10 |
| Month | `yyyyMM` | `202403` is March 2024 |
| Quarter | `yyyyQn` | `2024Q1` is January to March |
| Half a year | `yyyySn` | `2024S1` is January to June |
| Year | `yyyy` | `2024` |
| Financial year from July | `yyyyJuly` | `2024July` is July 2024 to June 2025 |

**Less common ones**

| Time | Write | Example |
|---|---|---|
| Two weeks | `yyyyBiWn` | `2024BiW1` is weeks 1 and 2 |
| Two months | `yyyyMMB` | `202401B` is January and February |
| Half a year from April | `yyyyAprilSn` | `2024AprilS1` is April to September |
| Financial year from April | `yyyyApril` | `2024April` |
| Financial year from October | `yyyyOct` | `2024Oct` |
| Week from Wednesday | `yyyyWedWn` | `2024WedW5` |
| Week from Thursday | `yyyyThuWn` | `2024ThuW6` |
| Week from Saturday | `yyyySatWn` | `2024SatW7` |
| Week from Sunday | `yyyySunWn` | `2024SunW8` |

To see what your server uses, run [`get_period_types()`](../../reference/dhis2-metadata/metadata-helpers.md).

## A time that moves

These follow today's date, so a report that runs each month never needs changing.

#### Months

| Write | You get |
|---|---|
| `THIS_MONTH`, `LAST_MONTH` | One month |
| `LAST_3_MONTHS`, `LAST_12_MONTHS` | One for each month |
| `MONTHS_THIS_YEAR`, `MONTHS_LAST_YEAR` | One for each month of the year |
| `LAST_6_BIMONTHS` | One for every two months |

#### Quarters

| Write | You get |
|---|---|
| `THIS_QUARTER`, `LAST_QUARTER` | One quarter |
| `LAST_4_QUARTERS` | One for each quarter |
| `QUARTERS_THIS_YEAR`, `QUARTERS_LAST_YEAR` | One for each quarter of the year |
| `THIS_SIX_MONTH`, `LAST_SIX_MONTH` | Half a year |

#### Years

| Write | You get |
|---|---|
| `THIS_YEAR`, `LAST_YEAR` | One year |
| `LAST_5_YEARS`, `LAST_10_YEARS` | One for each year |
| `THIS_FINANCIAL_YEAR`, `LAST_FINANCIAL_YEAR` | One financial year |
| `LAST_5_FINANCIAL_YEARS` | One for each financial year |

#### Weeks

| Write | You get |
|---|---|
| `THIS_WEEK`, `LAST_WEEK` | One week |
| `LAST_4_WEEKS`, `LAST_12_WEEKS`, `LAST_52_WEEKS` | One for each week |

> **LAST_12_MONTHS isn't LAST_YEAR**
>
> `LAST_12_MONTHS` ends last month, and gives a number for each one. `LAST_YEAR` is one number, for January to December.

## Make many at once

Every month of 2024:

``` r
paste0("2024", sprintf("%02d", 1:12))
```

```output
 [1] "202401" "202402" "202403" "202404" "202405" "202406" "202407" "202408"
 [9] "202409" "202410" "202411" "202412"
```

Every quarter of two years:

``` r
paste0(rep(2023:2024, each = 4), "Q", 1:4)
```

```output
[1] "2023Q1" "2023Q2" "2023Q3" "2023Q4" "2024Q1" "2024Q2" "2024Q3" "2024Q4"
```

Then give them all to `pe`:

```r
months <- paste0("2024", sprintf("%02d", 1:12))

get_analytics(
  dx %.d% "lYsfXxCw6Qi",
  pe %.d% months,
  ou %.d% "USER_ORGUNIT"
)
```

## Turn a period back into a date

``` r
period <- c("202401", "202402", "202403")

as.Date(paste0(period, "01"), format = "%Y%m%d")
```

```output
[1] "2024-01-01" "2024-02-01" "2024-03-01"
```
