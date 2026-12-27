# What, when and where

DHIS2 describes every number by what it counts, when, and where. Learn how to ask khisr for each one, and when to use a filter.

Every number in DHIS2 answers three things. DHIS2 calls them dimensions.

- **What** was counted: `dx`
- **When** it happened: `pe`
- **Where** it happened: `ou`

``` r
get_analytics(
  dx %.d% "lYsfXxCw6Qi",
  pe %.d% "LAST_12_MONTHS",
  ou %.d% "W6sNfkJcXGC"
)
```

## A column, or only a filter?

#### %.d% gives a column

You get a row for each month:

``` r
get_analytics(
  dx %.d% "lYsfXxCw6Qi",
  pe %.d% "LAST_12_MONTHS",
  ou %.d% "W6sNfkJcXGC"
)
```

#### %.f% only filters

The twelve months are added up, and there's no column for them:

``` r
get_analytics(
  dx %.d% "lYsfXxCw6Qi",
  pe %.f% "LAST_12_MONTHS",
  ou %.d% "W6sNfkJcXGC"
)
```

> **Which one?**
>
> If you'd put it on a chart, use `%.d%`. If it only says which data you want, use `%.f%`.

## What: dx

| You want | Write |
|---|---|
| A data element, such as cases | Its ID: `"lYsfXxCw6Qi"` |
| An indicator, such as a rate | Its ID |
| How many reports came in | The data set's ID and what you want: `"VEM58nY22sO.REPORTING_RATE"` |
| Everything in a group | `"DE_GROUP-<group ID>"` |

[Find an ID](https://khisr.damurka.com/articles/start-here/find-names-and-ids.md)

## When: pe

| You want | Write |
|---|---|
| January 2024 | `"202401"` |
| All of 2024 | `"2024"` |
| Last year | `"LAST_YEAR"` |
| Each of the last 12 months | `"LAST_12_MONTHS"` |

[Every way to write a period](https://khisr.damurka.com/articles/start-here/date-format.md)

## Where: ou

| You want | Write |
|---|---|
| One place | Its ID: `"W6sNfkJcXGC"` |
| Every county | `"LEVEL-2"` |
| The clinics in one county | `c("W6sNfkJcXGC", "LEVEL-5")` |
| Your own place | `"USER_ORGUNIT"` |
| The places just under yours | `"USER_ORGUNIT_CHILDREN"` |
| A group of places | `"OU_GROUP-<group ID>"` |

Levels have different names in each country. [More on levels](https://khisr.damurka.com/articles/guides/by-level.md#what-is-a-level)

## Split it further

| You want | Use |
|---|---|
| Age, sex and other splits | `co %.d% "all"` |
| Who paid for it, or which project | `ao %.d% "all"` |
| Public or private clinics | The ID of a group set, such as `J5jldMd8OHv %.d% c("group-1", "group-2")` |

To find a group set and its groups:

``` r
get_organisation_unit_groupsets()
get_organisation_unit_groups(groupSets.name %.eq% "Facility Ownership")
```

> **These are totals**
>
> [`get_analytics()`](../../reference/dhis2-analytics/get-analytics.md) gives numbers for places. For data about each person, see [Get data about people](https://khisr.damurka.com/articles/guides/tracker.md).
