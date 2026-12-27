# Get Aggregated (Pivot-Style) Event Analytics from DHIS2


(Experimental) `get_event_analytics_aggregate()` retrieves totals over Tracker events from DHIS2's `analytics/events/aggregate/{program}` endpoint. This is a genuinely different endpoint from [`get_event_analytics()`](./get-event-analytics.md)'s `analytics/events/query/{program}`: `query` returns line-list style rows (one row per matched dimension combination, event-count driven), while `aggregate` returns pivot-table style totals, and supports a `stage` parameter to scope to one program stage.

## Usage

```r
get_event_analytics_aggregate(
  program,
  stage = NULL,
  ...,
  return_type = c("uid", "name"),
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
| `program` | A program id. Used as a URL path segment, not a query parameter. |
| `stage` | Optional. A program stage id to scope the query to. |
| `...` | One or more [`analytics_dimension()`](./analytics-dimension.md) parameters (e.g. `ou`/`pe` dimensions via `%.d%`/`%.f%`), and/or other query parameters supported by your DHIS2 instance's Tracker analytics aggregate API. |
| `return_type` | Optional. `'uid'` (default) or `'name'` for the identifier scheme used in the response. |
| `retry` | Number of times to retry the API call in case of failure (defaults to 2). |
| `verbosity` | Level of HTTP information to print during the call. |
| `timeout` | Maximum number of seconds to wait for the API response. |
| `auth` | Optional. The authentication object. |
| `call` | The caller environment. |

## Value

A tibble of aggregated event totals, or `NULL` if none was retrieved.

## Details

The response shares the same `headers`/`rows` shape as [`get_analytics()`](./get-analytics.md). Unlike [`get_event_analytics()`](./get-event-analytics.md)'s `query` endpoint, this endpoint is confirmed live to be unpaginated (no `metaData.pager`, like `/api/analytics` itself) — it returns the full result set in one request.

## See also

[`get_event_analytics()`](./get-event-analytics.md) for the line-list `query` equivalent, [`get_enrollment_analytics_aggregate()`](./get-enrollment-analytics-aggregate.md) for the enrollment equivalent.

## Examples

``` r
get_event_analytics_aggregate(program = 'PREnRHSp3be',
                              stage = 'mj1stImcUCi',
                              ou %.d% 'USER_ORGUNIT',
                              pe %.d% 'LAST_12_MONTHS')
```
