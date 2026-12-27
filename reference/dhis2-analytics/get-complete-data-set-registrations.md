# Get Raw Data Set Completeness Registrations from a DHIS2 Instance


(Experimental) `get_complete_data_set_registrations()` retrieves the raw completeness-registration records (who marked a data set complete, and when) from DHIS2's `completeDataSetRegistrations` endpoint — the raw counterpart to [`get_data_sets_by_level()`](../experimental-functions/get-data-sets-by-level.md)'s aggregated reporting-rate view, the same way [`get_data_value_sets()`](./get-data-value-sets.md) complements [`get_analytics()`](./get-analytics.md).

## Usage

```r
get_complete_data_set_registrations(
  data_sets,
  org_units,
  children = NULL,
  periods,
  ...,
  retry = 2,
  verbosity = 0,
  timeout = 60,
  auth = NULL,
  call = caller_env()
)
```

## Arguments

| Argument | Description |
|---|---|
| `data_sets` | A vector of data set ids to scope the query to. |
| `org_units` | A vector of organisation unit ids to scope the query to. |
| `children` | Optional. If `TRUE`, also includes registrations for the descendants of `org_units`, not just `org_units` itself. DHIS2 defaults to `FALSE` (exact org units only) when not set. |
| `periods` | A vector of ISO period strings (e.g. `'202501'`). |
| `...` | Other query parameters supported by your DHIS2 instance's `completeDataSetRegistrations` endpoint. |
| `retry` | Number of times to retry the API call in case of failure (defaults to 2). |
| `verbosity` | Level of HTTP information to print during the call. |
| `timeout` | Maximum number of seconds to wait for the API response. |
| `auth` | Optional. The authentication object. |
| `call` | The caller environment. |

## Value

A tibble of registrations (`period`, `dataSet`, `organisationUnit`, `attributeOptionCombo`, `date`, `storedBy`, `completed`), or `NULL` if none were found.

## Details

Like `dataValueSets`, this endpoint is not paginated — it returns the full matching result set in a single response. Confirmed live against a public DHIS2 demo instance.

## See also

[`get_data_sets_by_level()`](../experimental-functions/get-data-sets-by-level.md) for aggregated reporting-rate metrics, [`get_data_value_sets()`](./get-data-value-sets.md) for the raw data-value equivalent.

## Examples

``` r
get_complete_data_set_registrations(data_sets = 'VEM58nY22sO',
                                    org_units = 'W6sNfkJcXGC',
                                    children = TRUE,
                                    periods = '202301')
```
