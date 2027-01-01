# Check the data

Before you trust a number from DHIS2, check who reported, look for values that seem wrong, and see who changed them.

A number that suddenly falls can mean fewer sick people, or fewer reports. Check in this order:

```mermaid
flowchart LR
  A[Did everyone<br>report?] --> B[Does any value<br>look wrong?]
  B --> C[What was<br>typed in?]
  C --> D[Who<br>changed it?]
```

> **The results are from Laos**
>
> They come from DHIS2's demo server, which is set up for Laos. Your server has other places, names and IDs.

### 1. Did everyone report?

``` r
get_data_sets_by_level(
  dataset_ids = "VEM58nY22sO",
  start_date = "2024-01-01",
  level = 2
)
```

```output
# A tibble: 666 × 12
  province      country country_id dataset period     month  year reporting_rate
  <chr>         <chr>   <chr>      <chr>   <date>     <ord> <dbl>          <dbl>
1 15 Xekong     Lao PDR IWp9dQGM0… Malari… 2026-07-01 July   2026           86.5
2 15 Xekong     Lao PDR IWp9dQGM0… Malari… 2026-08-01 Augu…  2026           86.5
3 06 Louangpha… Lao PDR IWp9dQGM0… Malari… 2025-10-01 Octo…  2025           85.2
4 15 Xekong     Lao PDR IWp9dQGM0… Malari… 2026-06-01 June   2026           86.5
5 07 Houaphan   Lao PDR IWp9dQGM0… Malari… 2025-01-01 Janu…  2025           80.2
# ℹ 661 more rows
# ℹ 4 more variables: reporting_rate_on_time <dbl>, actual_reports <dbl>,
#   actual_reports_on_time <dbl>, expected_reports <dbl>
```

To see who marked a report as complete, and when:

``` r
get_complete_data_set_registrations(
  data_sets = "VEM58nY22sO",
  org_units = "W6sNfkJcXGC",
  children = TRUE,
  periods = "202401"
)
```

```output
# A tibble: 32 × 7
  period dataSet  organisationUnit attributeOptionCombo date  storedBy completed
  <chr>  <chr>    <chr>            <chr>                <chr> <chr>    <lgl>    
1 202401 VEM58nY… HytsvNGpvJE      HllvX50cXC0          2022… automat… TRUE     
2 202401 VEM58nY… nCTTWjqiack      HllvX50cXC0          2022… automat… TRUE     
3 202401 VEM58nY… xOS21kEgDNa      HllvX50cXC0          2022… automat… TRUE     
4 202401 VEM58nY… rmJxaV9ggj7      HllvX50cXC0          2022… automat… TRUE     
5 202401 VEM58nY… xDHTXf02C9T      HllvX50cXC0          2022… automat… TRUE     
# ℹ 27 more rows
```

### 2. Does any value look wrong?
An outlier is a value far from the others for the same place:

``` r
get_analytics_outliers(
  data_elements = "lYsfXxCw6Qi",
  org_units = "W6sNfkJcXGC",
  start_date = "2024-01-01",
  end_date = "2024-12-31"
)
```

DHIS2 can also have rules, such as "tests can't be fewer than positive tests". To see which were broken:

``` r
get_validation_results(
  org_units = "W6sNfkJcXGC",
  start_date = "2024-01-01",
  end_date = "2024-12-31"
)
```

### 3. What was typed in?

``` r
get_data_value_sets(
  data_elements = "lYsfXxCw6Qi",
  org_units = "W6sNfkJcXGC",
  children = TRUE,
  periods = "202401"
)
```

```output
# A tibble: 20 × 10
  dataElement period orgUnit     categoryOptionCombo attributeOptionCombo value
  <chr>       <chr>  <chr>       <chr>               <chr>                <chr>
1 lYsfXxCw6Qi 202401 FV43JisquSm hF0pQZIn6Ch         HllvX50cXC0          0    
2 lYsfXxCw6Qi 202401 FV43JisquSm rtfSaMjPyq6         HllvX50cXC0          1    
3 lYsfXxCw6Qi 202401 CselRxCm5BO hF0pQZIn6Ch         HllvX50cXC0          1    
4 lYsfXxCw6Qi 202401 CselRxCm5BO oPcWGgS2Liz         HllvX50cXC0          1    
5 lYsfXxCw6Qi 202401 CselRxCm5BO rtfSaMjPyq6         HllvX50cXC0          0    
# ℹ 15 more rows
# ℹ 4 more variables: storedBy <chr>, created <chr>, lastUpdated <chr>,
#   followup <lgl>
```

You see each value, who entered it, when, and any comment.

### 4. Who changed it?

``` r
get_data_value_audits(
  data_elements = "lYsfXxCw6Qi",
  org_units = "W6sNfkJcXGC",
  periods = "202401"
)
```

> **Use children = TRUE**
>
> Values are usually typed in at a clinic. Without `children = TRUE`, you ask only about the place you named, and often get nothing.

## Choose how outliers are found

| `algorithm` | Compares each value to | Good for |
|---|---|---|
| `"Z_SCORE"` | The average | A quick look. This is the default |
| `"MOD_Z_SCORE"` | The middle value | Data that already has a few wild values |
| `"MIN_MAX"` | Limits set in DHIS2 | Data with agreed limits |

A higher `threshold` finds fewer.

## If you're not allowed

Outliers and validation results need extra rights in DHIS2. If you see `403` or "not authorised", ask the people who run your server for:

- Outlier detection
- Validation analysis
