# Check the data

Before you trust a number from DHIS2, check who reported, look for values that seem wrong, and see who changed them.

A number that suddenly falls can mean fewer sick people, or fewer reports. Check in this order:

```mermaid
flowchart LR
  A[Did everyone<br>report?] --> B[Does any value<br>look wrong?]
  B --> C[What was<br>typed in?]
  C --> D[Who<br>changed it?]
```

### 1. Did everyone report?

``` r
get_data_sets_by_level(
  dataset_ids = "VEM58nY22sO",
  start_date = "2024-01-01",
  level = 2
)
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
