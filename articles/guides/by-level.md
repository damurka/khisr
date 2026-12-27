# Get tables with names

Three khisr functions return tables that already have the names of places, data elements and months, so you don't join them yourself.

[`get_analytics()`](../../reference/dhis2-analytics/get-analytics.md) gives you IDs or names, just as DHIS2 sends them. These three do more of the work, and give you a column for each level of place.

- [Numbers](#numbers): [`get_analytics_by_level()`](../../reference/experimental-functions/get-analytics-by-level.md)
- [Reporting rates](#reporting-rates): [`get_data_sets_by_level()`](../../reference/experimental-functions/get-data-sets-by-level.md)
- [Places](#places): [`get_organisations_by_level()`](../../reference/experimental-functions/get-organisations-by-level.md)

> **These are experimental**
>
> They work, but their arguments may still change in a later version.

## What is a level?

DHIS2 keeps places in a tree. In Kenya it goes like this:

```mermaid
flowchart TD
  A[1. Country] --> B[2. County]
  B --> C[3. Sub-county]
  C --> D[4. Ward]
  D --> E[5. Health facility]
```

Other countries have other levels. See yours:

``` r
get_organisation_unit_levels(fields = c("level", "name"))
```

## Numbers

``` r
cases <- get_analytics_by_level(
  element_ids = c("lYsfXxCw6Qi", "GxlrIgMyEf4"),
  start_date = "2024-01-01",
  end_date = "2024-12-31",
  level = 3
)
```

Your table has:

| Columns | What's in them |
|---|---|
| One for each level, down to yours | Such as `country`, `county` and `subcounty` |
| `element` | The data element's name |
| `category` | The split, such as an age group |
| `period`, `month`, `year` | When |
| `value` | The number |

You get a row for every month. Add them up yourself:

``` r
cases |>
  dplyr::summarise(cases = sum(value), .by = c(county, year))
```

## Reporting rates

How many clinics sent in their reports:

``` r
get_data_sets_by_level(
  dataset_ids = "VEM58nY22sO",
  start_date = "2024-01-01",
  level = 2
)
```

Each month has reports expected, reports sent, and the rate. It also says how many were on time.

## Places

Every sub-county, with its county and country beside it:

``` r
get_organisations_by_level(level = 3)
```

There's an ID next to each name, such as `county_id`. Join on the ID: two places can share a name.

## Only some places

Give their IDs in `org_ids`:

``` r
get_analytics_by_level(
  element_ids = "lYsfXxCw6Qi",
  start_date = "2024-01-01",
  level = 5,
  org_ids = "W6sNfkJcXGC"
)
```

> **Level 5 can be very big**
>
> Every clinic, every month and every age group is a lot of rows. Start with one month and one county.
