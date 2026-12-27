# Get Organisations by Level


(Experimental) `get_organisations_by_level()` is an experimental function that retrieves the organisation units along with their parent units.

## Usage

```r
get_organisations_by_level(
  level = 1,
  org_ids = NULL,
  auth = NULL,
  call = caller_env()
)
```

## Arguments

| Argument | Description |
|---|---|
| `level` | An integer specifying the desired organisation level (default level 1). |
| `org_ids` | Optional. A vector of organisation identifiers whose details are being retrieved. |
| `auth` | Optional. The authentication object |
| `call` | The call environment. |

## Value

A tibble containing the organisation units and their parent units up to the specified level. For each ancestor level, both a name column (e.g. `county`) and an id column (e.g. `county_id`) are included, so results can be joined back to other org-unit-keyed data by id rather than name — two different org units at the same level can share a name, a real, known DHIS2 data-quality issue.

## Examples

``` r
# Fetch all the organisation units metadata
organisations <- get_organisations_by_level(level = 2)
organisations
```
