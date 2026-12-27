# Retrieves Data Set Reporting Rate Metrics


(Experimental) `get_data_sets_by_level()` fetches the data set reporting metrics. The metric can be REPORTING_RATE, REPORTING_RATE_ON_TIME, ACTUAL_REPORTS, ACTUAL_REPORTS_ON_TIME, EXPECTED_REPORTS.

## Usage

```r
get_data_sets_by_level(
  dataset_ids,
  start_date,
  end_date = NULL,
  level = 1,
  org_ids = NULL,
  ...,
  auth = NULL,
  call = caller_env()
)
```

## Arguments

| Argument | Description |
|---|---|
| `dataset_ids` | Required vector of data sets IDs for which to retrieve data. Required. |
| `start_date` | Optional start date to retrieve data. It is required and in the format `YYYY-MM-dd`. |
| `end_date` | Optional ending date for data retrieval (default is the current date). |
| `level` | Required desired organisation level of data (default: level 1) . |
| `org_ids` | Optional list of organization units IDs to be filtered. |
| `...` | Other analytics query options passed onto the DHIS2 `analytics` endpoint (e.g. additional dimension/filter arguments). Not forwarded to the organisation unit or data set metadata lookups this function also performs. |
| `auth` | Optional. The authentication object. |
| `call` | The caller environment. |

## Value

A tibble with detailed information, including:

- Geographical identifiers (country, subnational, district, facility, depending on level)
- Reporting period (month, year, fiscal year)
- The reporting metric can be REPORTING_RATE, REPORTING_RATE_ON_TIME, ACTUAL_REPORTS, ACTUAL_REPORTS_ON_TIME, EXPECTED_REPORTS.

## See also

- [`get_organisations_by_level()`](./get-organisations-by-level.md) for getting the organisations units
- [`get_data_sets()`](../dhis2-metadata/metadata-helpers.md) for retrieving the data sets

## Examples

``` r
# The Malaria elimination dataset
dataset_id = c('VEM58nY22sO')

# Download data from February 2023 to current date
data <- get_data_sets_by_level(dataset_ids = dataset_id,
                               start_date = '2023-02-01')
data
```
