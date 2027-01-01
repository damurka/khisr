# Retrieves Aggregated Enrollment Analytics Data from DHIS2


(Experimental) `get_enrollment_analytics()` retrieves aggregated, dimensional analytics over Tracker enrollments from DHIS2's `analytics/enrollments/query/{program}` endpoint — as opposed to [`get_enrollments()`](../dhis2-tracker/get-enrollments.md), which returns raw individual enrollment records from the Tracker API. Use this when you want counts/aggregates across dimensions (e.g. enrollments by org unit and period), not the underlying records themselves.

## Usage

```r
get_enrollment_analytics(
  program,
  ...,
  return_type = c("uid", "name"),
  page_size = 1000,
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
| `...` | One or more [`analytics_dimension()`](./analytics-dimension.md) parameters (e.g. `ou`/`pe` dimensions via `%.d%`/`%.f%`), and/or other query parameters supported by your DHIS2 instance's Tracker analytics query API. |
| `return_type` | Optional. `'uid'` (default) or `'name'` for the identifier scheme used in the response. Either way, `ou` is the ID of the place and `ouname` is its name. |
| `page_size` | Number of records to request per page (default 1000). |
| `retry` | Number of times to retry the API call in case of failure (defaults to 2). |
| `verbosity` | Level of HTTP information to print during the call. |
| `timeout` | Maximum number of seconds to wait for the API response. |
| `auth` | Optional. The authentication object. |
| `call` | The caller environment. |

## Value

A tibble of aggregated enrollment analytics data, or `NULL` if none was retrieved.

## Details

The response shares the same `headers`/`rows` shape as [`get_analytics()`](./get-analytics.md). Pagination is automatic; see [`get_event_analytics()`](./get-event-analytics.md)'s details for a note on this endpoint family's pagination behaviour (a different, silently truncating shape confirmed live against a public DHIS2 demo instance for the `events` variant, which this function shares the same underlying engine with).

## See also

[`get_enrollments()`](../dhis2-tracker/get-enrollments.md) for raw individual enrollment records, [`get_event_analytics()`](./get-event-analytics.md) for the event equivalent, [`get_analytics()`](./get-analytics.md) for aggregate (non-Tracker) analytics.

## Examples

``` r
# Enrollments for a program, by org unit, over the last 12 months
get_enrollment_analytics(program = 'PREnRHSp3be',
                         ou %.d% 'USER_ORGUNIT',
                         pe %.d% 'LAST_12_MONTHS')
```

```output
# A tibble: 270 × 16
   pi          tei     enrollmentdate incidentdate storedby createdbydisplayname
   <chr>       <chr>   <chr>          <chr>        <chr>    <chr>               
 1 Ig9NH5sKWiJ FYMYPA… 2026-11-22 00… 2026-06-06 … stefano  Perotti, Stefano (s…
 2 AnWv3eGQtyC vwORSL… 2026-12-20 00… 2026-06-06 … stefano  Perotti, Stefano (s…
 3 qMBqoFYqgtP OJDIrx… 2026-07-01 00… 2026-06-06 … stefano  Perotti, Stefano (s…
 4 HmZ9Jn8ZAa3 nvtThP… 2026-10-16 00… 2026-06-06 … stefano  Perotti, Stefano (s…
 5 dX7K0KCTl25 VPbfY1… 2026-12-06 00… 2026-06-06 … stefano  Perotti, Stefano (s…
 6 wohQ7gNenj6 PTOu4e… 2026-12-21 00… 2026-06-06 … stefano  Perotti, Stefano (s…
 7 BS4PDcDXle5 DIq96K… 2026-12-23 00… 2026-06-06 … stefano  Perotti, Stefano (s…
 8 vARbqJyjbd7 Ke6bkn… 2026-02-18 00… 2026-06-06 … stefano  Perotti, Stefano (s…
 9 zGQSVfXF4Ge ZdeOVj… 2026-10-13 00… 2026-06-06 … stefano  Perotti, Stefano (s…
10 ggsUW1zAkmI zpcvHc… 2026-12-12 00… 2026-06-06 … stefano  Perotti, Stefano (s…
# ℹ 260 more rows
# ℹ 10 more variables: lastupdatedbydisplayname <chr>, lastupdated <chr>,
#   geometry <chr>, longitude <dbl>, latitude <dbl>, ouname <chr>,
#   ounamehierarchy <chr>, oucode <chr>, programstatus <chr>, ou <chr>
```
