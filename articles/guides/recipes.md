# Recipes

Ready-made khisr questions to copy. Totals by month, one county against another, rates, charts and files for Excel.

Copy one, then change the IDs. The IDs here are examples, and yours will be different. [Find yours](https://khisr.damurka.com/articles/start-here/find-names-and-ids.md)

> **The results are from Laos**
>
> They come from DHIS2's demo server, which is set up for Laos. Your server has other places, names and IDs.

``` r
library(khisr)
library(dplyr)
library(ggplot2)

khis_cred(config_path = "path/to/secret.json")
```

## One number for each month

``` r
get_analytics(
  dx %.d% "lYsfXxCw6Qi",
  pe %.d% "LAST_12_MONTHS",
  ou %.f% "USER_ORGUNIT"
)
```

```output
# A tibble: 12 × 3
  dx          pe     value
  <chr>       <chr>  <dbl>
1 lYsfXxCw6Qi 202604   517
2 lYsfXxCw6Qi 202603   515
3 lYsfXxCw6Qi 202606   876
4 lYsfXxCw6Qi 202605   730
5 lYsfXxCw6Qi 202608   754
# ℹ 7 more rows
```

`ou` has `%.f%`, so you get no column for the place. The numbers are for all the places you can see.

## One number for each province

``` r
get_analytics(
  dx %.d% "lYsfXxCw6Qi",
  pe %.f% "LAST_YEAR",
  ou %.d% "LEVEL-2"
)
```

```output
# A tibble: 18 × 3
  dx          ou          value
  <chr>       <chr>       <dbl>
1 lYsfXxCw6Qi RdNV4tTRNEo   208
2 lYsfXxCw6Qi VWGSudnonm5     2
3 lYsfXxCw6Qi hdeC7uX9Cko   351
4 lYsfXxCw6Qi quFXhkOJGB4    82
5 lYsfXxCw6Qi pFCZqWnXtoU  2606
# ℹ 13 more rows
```

`LEVEL-2` means every place on the second level, such as provinces or counties. For names in place of IDs, use [`get_analytics_by_level()`](./by-level.md).

## The clinics in one province

Give the province and the level together. Clinics are on level 4 here, and on level 5 in Kenya:

``` r
get_analytics(
  dx %.d% "lYsfXxCw6Qi",
  pe %.d% "2024",
  ou %.d% c("W6sNfkJcXGC", "LEVEL-4")
)
```

```output
# A tibble: 14 × 4
  dx          pe    ou          value
  <chr>       <chr> <chr>       <dbl>
1 lYsfXxCw6Qi 2024  zZJMzjivp7q     7
2 lYsfXxCw6Qi 2024  MtrIegN7uXK    10
3 lYsfXxCw6Qi 2024  rmJxaV9ggj7    18
4 lYsfXxCw6Qi 2024  WGL7eIQhJNL     5
5 lYsfXxCw6Qi 2024  JKmnoq8c2DK     2
# ℹ 9 more rows
```

## Between two dates

``` r
get_analytics(
  dx %.d% "lYsfXxCw6Qi",
  ou %.d% "USER_ORGUNIT",
  pe %.d% "all",
  startDate = "2024-03-01",
  endDate = "2024-08-31"
)
```

```output
# A tibble: 6 × 4
  dx          ou          pe     value
  <chr>       <chr>       <chr>  <dbl>
1 lYsfXxCw6Qi IWp9dQGM0bS 202407  1066
2 lYsfXxCw6Qi IWp9dQGM0bS 202408   988
3 lYsfXxCw6Qi IWp9dQGM0bS 202405   983
4 lYsfXxCw6Qi IWp9dQGM0bS 202406  1076
5 lYsfXxCw6Qi IWp9dQGM0bS 202403  1380
# ℹ 1 more row
```

## Split by age or sex

`co` is how DHIS2 splits a number:

``` r
get_analytics(
  dx %.d% "lYsfXxCw6Qi",
  co %.d% "all",
  pe %.f% "LAST_YEAR",
  ou %.f% "USER_ORGUNIT"
)
```

```output
# A tibble: 3 × 3
  dx          co          value
  <chr>       <chr>       <dbl>
1 lYsfXxCw6Qi rtfSaMjPyq6  2391
2 lYsfXxCw6Qi hF0pQZIn6Ch  5701
3 lYsfXxCw6Qi oPcWGgS2Liz  1561
```

[`get_analytics_by_level()`](../../reference/experimental-functions/get-analytics-by-level.md) gives you the names of the age groups too.

## Who has sent in their reports

Put the kind of number after the data set's ID:

``` r
get_analytics(
  dx %.d% "VEM58nY22sO.REPORTING_RATE",
  pe %.d% "LAST_12_MONTHS",
  ou %.d% "LEVEL-2"
)
```

```output
# A tibble: 216 × 4
  dx                         pe     ou          value
  <chr>                      <chr>  <chr>       <dbl>
1 VEM58nY22sO.REPORTING_RATE 202607 K27JzTKmBKh  72.4
2 VEM58nY22sO.REPORTING_RATE 202608 FRmrFTE63D0  90.2
3 VEM58nY22sO.REPORTING_RATE 202607 dOhqCNenSjS  86.5
4 VEM58nY22sO.REPORTING_RATE 202608 dOhqCNenSjS  86.5
5 VEM58nY22sO.REPORTING_RATE 202606 dOhqCNenSjS  86.5
# ℹ 211 more rows
```

**The other numbers you can ask for**

| Write | You get |
|---|---|
| `REPORTING_RATE` | Reports sent, as a percentage |
| `REPORTING_RATE_ON_TIME` | Reports sent on time, as a percentage |
| `ACTUAL_REPORTS` | How many were sent |
| `EXPECTED_REPORTS` | How many there should be |

## Turn a month into a date

DHIS2 writes March 2024 as `202403`. For a chart, make it a date:

``` r
as.Date(paste0("202403", "01"), format = "%Y%m%d")
```

```output
[1] "2024-03-01"
```

## Draw a line for each province

[`get_analytics_by_level()`](../../reference/experimental-functions/get-analytics-by-level.md) gives you the names, and has already made each month a date:

``` r
get_analytics_by_level(
  "lYsfXxCw6Qi",
  start_date = "2024-01-01",
  end_date = "2024-12-31",
  level = 2
) |>
  summarise(cases = sum(value), .by = c(province, period)) |>
  ggplot(aes(period, cases, colour = province)) +
  geom_line()
```

![A line for each province, showing its malaria cases in each month of 2024](</vignettes/articles/figure/recipes/unnamed-chunk-10-1.png>)

## Save it for Excel

``` r
cases <- get_analytics_by_level("lYsfXxCw6Qi", start_date = "2024-01-01", level = 2)

write.csv(cases, "cases.csv", row.names = FALSE)
```

## Ask once, use it all day

A big question can take minutes. Save the answer, and read it back next time:

``` r
if (!file.exists("cases.rds")) {
  cases <- get_analytics_by_level("lYsfXxCw6Qi", start_date = "2020-01-01", level = 4)
  saveRDS(cases, "cases.rds")
}

cases <- readRDS("cases.rds")
```

Delete `cases.rds` when you want fresh numbers.
