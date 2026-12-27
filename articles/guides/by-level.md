# Get tables with names

Three khisr functions return tables that already have the names of places, data elements and months, so you don't join them yourself.

[`get_analytics()`](../../reference/dhis2-analytics/get-analytics.md) gives you IDs or names, just as DHIS2 sends them. These three do more of the work, and give you a column for each level of place.

- [Numbers](#numbers): [`get_analytics_by_level()`](../../reference/experimental-functions/get-analytics-by-level.md)
- [Reporting rates](#reporting-rates): [`get_data_sets_by_level()`](../../reference/experimental-functions/get-data-sets-by-level.md)
- [Places](#places): [`get_organisations_by_level()`](../../reference/experimental-functions/get-organisations-by-level.md)

> **These are experimental**
>
> They work, but their arguments may still change in a later version.

> **The results are from Laos**
>
> They come from DHIS2's demo server, which is set up for Laos. Your server has other places, names and IDs.

## What is a level?

DHIS2 keeps places in a tree. In Kenya it goes like this:

```mermaid
flowchart TD
  A[1. Country] --> B[2. County]
  B --> C[3. Sub-county]
  C --> D[4. Ward]
  D --> E[5. Health facility]
```

Other countries have other levels. This shows yours. Here you see the demo server's:

``` r
get_organisation_unit_levels(fields = c("level", "name"))
```

```output
# A tibble: 4 × 2
  name     level
  <chr>    <int>
1 Country      1
2 District     3
3 Facility     4
4 Province     2
```

## Numbers

``` r
cases <- get_analytics_by_level(
  element_ids = c("lYsfXxCw6Qi", "GxlrIgMyEf4"),
  start_date = "2024-01-01",
  end_date = "2024-12-31",
  level = 3
)
cases
```

```output
# A tibble: 3,200 × 11
  value district       country province  country_id province_id element category
  <dbl> <chr>          <chr>   <chr>     <chr>      <chr>       <chr>   <chr>   
1     1 1407 Lao-ngam  Lao PDR 14 Salav… IWp9dQGM0… TOgZ99Jv0bN MAL - … 0-4 yea…
2     1 1703 Sanamxai  Lao PDR 17 Attapu IWp9dQGM0… hRQsZhmvqgS MAL - … 15+ yea…
3     3 1403 Toumlan   Lao PDR 14 Salav… IWp9dQGM0… TOgZ99Jv0bN MAL - … 5-14 ye…
4    16 1703 Sanamxai  Lao PDR 17 Attapu IWp9dQGM0… hRQsZhmvqgS MAL - … 15+ yea…
5     9 1606 Phonthong Lao PDR 16 Champ… IWp9dQGM0… sv6c7CpPcrc MAL - … 15+ yea…
# ℹ 3,195 more rows
# ℹ 3 more variables: period <date>, month <ord>, year <dbl>
```

Your table has:

| Columns | What's in them |
|---|---|
| One for each level, down to yours | Named after your levels, such as `country` and `province` |
| `element` | The data element's name |
| `category` | The split, such as an age group |
| `period`, `month`, `year` | When |
| `value` | The number |

You get a row for every month. Add them up yourself:

``` r
cases |>
  dplyr::summarise(total = sum(value), .by = c(province, element, year))
```

```output
# A tibble: 47 × 4
  province       element                                 year total
  <chr>          <chr>                                  <dbl> <dbl>
1 14 Salavan     MAL - Malaria confirmed cases reported  2024  2739
2 17 Attapu      MAL - Malaria deaths                    2024    18
3 17 Attapu      MAL - Malaria confirmed cases reported  2024   767
4 16 Champasak   MAL - Malaria confirmed cases reported  2024  4703
5 08 Xainyabouli MAL - Malaria deaths                    2024    33
# ℹ 42 more rows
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

```output
# A tibble: 648 × 12
  province      country country_id dataset period     month  year reporting_rate
  <chr>         <chr>   <chr>      <chr>   <date>     <ord> <dbl>          <dbl>
1 15 Xekong     Lao PDR IWp9dQGM0… Malari… 2026-07-01 July   2026           86.5
2 15 Xekong     Lao PDR IWp9dQGM0… Malari… 2026-08-01 Augu…  2026           86.5
3 06 Louangpha… Lao PDR IWp9dQGM0… Malari… 2025-10-01 Octo…  2025           85.2
4 15 Xekong     Lao PDR IWp9dQGM0… Malari… 2026-06-01 June   2026           86.5
5 07 Houaphan   Lao PDR IWp9dQGM0… Malari… 2025-01-01 Janu…  2025           80.2
# ℹ 643 more rows
# ℹ 4 more variables: reporting_rate_on_time <dbl>, actual_reports <dbl>,
#   actual_reports_on_time <dbl>, expected_reports <dbl>
```

Each month has reports expected, reports sent, and the rate. It also says how many were on time.

## Places

Every place on level 3, with the places it belongs to beside it:

``` r
get_organisations_by_level(level = 3)
```

```output
# A tibble: 148 × 6
  id          district          country province          country_id province_id
  <chr>       <chr>             <chr>   <chr>             <chr>      <chr>      
1 J41dVMJoZF7 0101 Chanthabouli Lao PDR 01 Vientiane Cap… IWp9dQGM0… W6sNfkJcXGC
2 VvDJca31fkJ 0102 Sikhottabong Lao PDR 01 Vientiane Cap… IWp9dQGM0… W6sNfkJcXGC
3 wQkVGahF58I 0103 Xaisettha    Lao PDR 01 Vientiane Cap… IWp9dQGM0… W6sNfkJcXGC
4 utPJtI4qYl7 0104 Sisattanak   Lao PDR 01 Vientiane Cap… IWp9dQGM0… W6sNfkJcXGC
5 C9ncRif5rMV 0105 Naxaythong   Lao PDR 01 Vientiane Cap… IWp9dQGM0… W6sNfkJcXGC
# ℹ 143 more rows
```

There's an ID next to each name, such as `province_id`. Join on the ID: two places can share a name.

## Only some places

Give their IDs in `org_ids`:

``` r
get_analytics_by_level(
  element_ids = "lYsfXxCw6Qi",
  start_date = "2024-01-01",
  end_date = "2024-01-31",
  level = 4,
  org_ids = "W6sNfkJcXGC"
)
```

```output
# A tibble: 20 × 13
  value facility    country province district country_id province_id district_id
  <dbl> <chr>       <chr>   <chr>    <chr>    <chr>      <chr>       <chr>      
1     1 0108 DH Sa… Lao PDR 01 Vien… 0108 Sa… IWp9dQGM0… W6sNfkJcXGC y7jFepm7IF6
2     1 HC Ilainua  Lao PDR 01 Vien… 0105 Na… IWp9dQGM0… W6sNfkJcXGC C9ncRif5rMV
3     1 HC Pakton   Lao PDR 01 Vien… 0108 Sa… IWp9dQGM0… W6sNfkJcXGC y7jFepm7IF6
4     0 HC Banboua  Lao PDR 01 Vien… 0105 Na… IWp9dQGM0… W6sNfkJcXGC C9ncRif5rMV
5     0 HC Phonxai… Lao PDR 01 Vien… 0105 Na… IWp9dQGM0… W6sNfkJcXGC C9ncRif5rMV
# ℹ 15 more rows
# ℹ 5 more variables: element <chr>, category <chr>, period <date>,
#   month <ord>, year <dbl>
```

> **Clinics can be very big**
>
> Every clinic, every month and every age group is a lot of rows. Start with one month and one place, as here.
