# Get started


khisr gets data from any DHIS2 server into R. You need an account on the server.

## 1. Sign in

Put your details in a file, so they stay out of your code:

``` json
{
  "credentials": {
    "username": "your-username",
    "password": "your-password",
    "server": "https://dhis2.example.org"
  }
}
```

Then tell khisr where the file is:

``` r
library(khisr)
khis_cred(config_path = "path/to/secret.json")
```

You can use a token in place of a password. The help page of [`khis_cred()`](../reference/authorization-credentials/khis-cred.md) shows how.

## 2. Find what you need

DHIS2 gives everything an ID. Search by name to find it:

``` r
get_data_elements(name %.like% "malaria")
#> # A tibble: 100 × 2
#>   name                                                                     id   
#>   <chr>                                                                    <chr>
#> 1 AFI - Any antimicrobial medications (ex: antibiotics, antimalarials) ta… hdJq…
#> 2 CH119b - Febrile cases of malaria                                        AJhP…
#> 3 CH120b - Suspected cases of malaria                                      AWo1…
#> 4 CH120b - Suspected cases of malaria atypique                             OUWs…
#> 5 CH121 - Confirmed malaria cases                                          lYX5…
#> # ℹ 95 more rows
```

Places work the same way. In Kenya, level 2 is the counties. Here it's the provinces:

``` r
provinces <- get_organisation_units(level %.eq% 2)
provinces
#> # A tibble: 18 × 2
#>   name                 id         
#>   <chr>                <chr>      
#> 1 01 Vientiane Capital W6sNfkJcXGC
#> 2 02 Phongsali         YvLOmtTQD6b
#> 3 03 Louangnamtha      XKGgynPS1WZ
#> 4 04 Oudomxai          rO2RVJWHpCe
#> 5 05 Bokeo             FRmrFTE63D0
#> # ℹ 13 more rows
```

Other ways to match are `%.eq%` for exactly this, `%.in%` for one from a list, and `%.^like%` for the start of a name.

## 3. Ask a question

A question says what, when and where:

``` r
get_analytics(
  dx %.d% c("lYsfXxCw6Qi", "GxlrIgMyEf4"),
  pe %.d% "LAST_YEAR",
  ou %.d% provinces$id
)
#> # A tibble: 36 × 4
#>   dx          pe    ou          value
#>   <chr>       <chr> <chr>       <dbl>
#> 1 GxlrIgMyEf4 2025  RdNV4tTRNEo   250
#> 2 GxlrIgMyEf4 2025  VWGSudnonm5   269
#> 3 lYsfXxCw6Qi 2025  vBWtCmNNnCG    64
#> 4 GxlrIgMyEf4 2025  pFCZqWnXtoU   481
#> 5 lYsfXxCw6Qi 2025  TOgZ99Jv0bN  1734
#> # ℹ 31 more rows
```

The three parts are:

| Part | Means | Examples |
|:-----|:------|:---------|
| `dx` | What | The ID of a data element or an indicator |
| `pe` | When | `"202401"`, `"2024"`, `"LAST_12_MONTHS"` |
| `ou` | Where | The ID of a place, `"LEVEL-2"`, `"USER_ORGUNIT"` |

## 4. Choose your columns

After `%.d%`, a part gets a column. After `%.f%`, it only says which data you want. This gives one total for each data element:

``` r
get_analytics(
  dx %.d% c("lYsfXxCw6Qi", "GxlrIgMyEf4"),
  pe %.f% "LAST_YEAR",
  ou %.f% provinces$id
)
#> # A tibble: 2 × 2
#>   dx          value
#>   <chr>       <dbl>
#> 1 lYsfXxCw6Qi  9653
#> 2 GxlrIgMyEf4  4609
```

To get names in place of IDs, use [`get_analytics_by_level()`](../reference/experimental-functions/get-analytics-by-level.md).

## What else is there?

| You want | Use |
|:---------|:----|
| A table with the names of places and months | [`get_analytics_by_level()`](../reference/experimental-functions/get-analytics-by-level.md) |
| Which clinics have reported | [`get_data_sets_by_level()`](../reference/experimental-functions/get-data-sets-by-level.md) |
| Values as they were typed in | [`get_data_value_sets()`](../reference/dhis2-analytics/get-data-value-sets.md) |
| Values that look wrong | [`get_analytics_outliers()`](../reference/dhis2-analytics/get-analytics-outliers.md) |
| People and their visits | [`get_tracked_entities()`](../reference/dhis2-tracker/get-tracked-entities.md), [`get_events()`](../reference/dhis2-tracker/get-events.md) |
| Boundaries for a map | [`get_geo_features()`](../reference/dhis2-system-utilities/get-geo-features.md) |

There's a guide for each of these at <https://khisr.damurka.com>.
