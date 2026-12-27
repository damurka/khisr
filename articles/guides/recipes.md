# Recipes

Ready-made khisr questions to copy. Totals by month, one county against another, rates, charts and files for Excel.

Copy one, then change the IDs. The IDs here are examples, and yours will be different. [Find yours](https://khisr.damurka.com/articles/start-here/find-names-and-ids.md)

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

`ou` has `%.f%`, so you get no column for the place. The numbers are for all the places you can see.

## One number for each county

``` r
get_analytics(
  dx %.d% "lYsfXxCw6Qi",
  pe %.f% "LAST_YEAR",
  ou %.d% "LEVEL-2",
  return_type = "name"
)
```

`LEVEL-2` means every place on the second level. `return_type = "name"` gives names in place of IDs.

## The clinics in one county

Give the county and the level together:

``` r
get_analytics(
  dx %.d% "lYsfXxCw6Qi",
  pe %.d% "2024",
  ou %.d% c("W6sNfkJcXGC", "LEVEL-5")
)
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

## Split by age or sex

`co` is how DHIS2 splits a number:

``` r
get_analytics(
  dx %.d% "lYsfXxCw6Qi",
  co %.d% "all",
  pe %.f% "LAST_YEAR",
  ou %.f% "USER_ORGUNIT",
  return_type = "name"
)
```

## Who has sent in their reports

Put the kind of number after the data set's ID:

``` r
get_analytics(
  dx %.d% "VEM58nY22sO.REPORTING_RATE",
  pe %.d% "LAST_12_MONTHS",
  ou %.d% "LEVEL-2"
)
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

## Draw a line for each county

``` r
get_analytics(
  dx %.f% "lYsfXxCw6Qi",
  pe %.d% "LAST_12_MONTHS",
  ou %.d% "LEVEL-2"
) |>
  mutate(month = as.Date(paste0(pe, "01"), format = "%Y%m%d")) |>
  ggplot(aes(month, value, colour = ou)) +
  geom_line()
```

## Save it for Excel

``` r
cases <- get_analytics_by_level("lYsfXxCw6Qi", start_date = "2024-01-01", level = 2)

write.csv(cases, "cases.csv", row.names = FALSE)
```

## Ask once, use it all day

A big question can take minutes. Save the answer, and read it back next time:

``` r
if (!file.exists("cases.rds")) {
  cases <- get_analytics_by_level("lYsfXxCw6Qi", start_date = "2020-01-01", level = 5)
  saveRDS(cases, "cases.rds")
}

cases <- readRDS("cases.rds")
```

Delete `cases.rds` when you want fresh numbers.
