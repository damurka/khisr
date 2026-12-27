# Get data about people

Get patients, the programmes they joined and each of their visits from DHIS2 Tracker, and unpack them into ordinary tables.

[`get_analytics()`](../../reference/dhis2-analytics/get-analytics.md) gives totals. DHIS2 Tracker keeps a record for each person, and these functions read it.

> **These are patients' records**
>
> They can have names, phone numbers and test results. Only take what you need, keep it safe, and never put it on GitHub.

## How it fits together

```mermaid
flowchart LR
  A[Person<br>tracked entity] --> B[Joins a programme<br>enrolment]
  B --> C[First visit<br>event]
  B --> D[Next visit<br>event]
  A -.- E[Mother, or a contact<br>relationship]
```

| You want | Use |
|---|---|
| The people | [`get_tracked_entities()`](../../reference/dhis2-tracker/get-tracked-entities.md) |
| When each one joined | [`get_enrollments()`](../../reference/dhis2-tracker/get-enrollments.md) |
| Their visits, and what was recorded | [`get_events()`](../../reference/dhis2-tracker/get-events.md) |
| Who is linked to whom | [`get_relationships()`](../../reference/dhis2-tracker/get-relationships.md) |

## Get the people

### 1. Find the programme

``` r
get_programs(name %.like% "antenatal")
```

### 2. Say where

``` r
people <- get_tracked_entities(
  program = "PREnRHSp3be",
  org_units = "IWp9dQGM0bS",
  org_unit_mode = "DESCENDANTS",
  fields = c("trackedEntity", "orgUnit", "attributes")
)
```

`DESCENDANTS` means this place and everything under it. Without `attributes` in `fields`, you get the people but not what's recorded about them.

### 3. Unpack what's recorded
`attributes` holds a small list for each person. This makes a row for each thing recorded:

``` r
people |>
  dplyr::select(trackedEntity, attributes) |>
  tidyr::unnest_longer(attributes) |>
  tidyr::unnest_wider(attributes, names_sep = "_")
```

## Choose the places

| `org_unit_mode` | Which places |
|---|---|
| `SELECTED` | Only the one you name |
| `CHILDREN` | That one, and those just under it |
| `DESCENDANTS` | That one, and everything under it |
| `ACCESSIBLE` | Everything you can see |
| `CAPTURE` | Everywhere you can enter data |
| `ALL` | The whole server, if you're allowed |

[`get_events()`](../../reference/dhis2-tracker/get-events.md) takes one place, in `org_unit`. The others take several, in `org_units`.

## Find some of the people

Put the ID of what's recorded on the left. These have a `t` in them, for tracker:

``` r
get_tracked_entities(
  program = "PREnRHSp3be",
  org_units = "IWp9dQGM0bS",
  org_unit_mode = "DESCENDANTS",
  mTYYajEhlPY %.tsw% "Jo"
)
```

The ways to match are:

| You want | Write |
|---|---|
| Exactly this, or not this | `%.teq%`, `%.tne%` |
| The start, or the end | `%.tsw%`, `%.tew%` |
| Anywhere | `%.tlike%` |
| One from a list | `%.tin%` |
| More than, or at least | `%.tgt%`, `%.tge%` |
| Less than, or at most | `%.tlt%`, `%.tle%` |
| Has nothing in it | `tracked_entity_filter("mTYYajEhlPY", "null", NULL)` |

> **Not the same as %.like%**
>
> `%.like%` and `%.eq%` are for [names and IDs](https://khisr.damurka.com/articles/start-here/find-names-and-ids.md). Here you need the ones with a `t`.

To find the IDs, use [`get_tracked_entity_attributes()`](../../reference/dhis2-metadata/metadata-helpers.md).

## Get their visits

``` r
visits <- get_events(
  program = "PREnRHSp3be",
  org_unit = "IWp9dQGM0bS",
  org_unit_mode = "DESCENDANTS",
  occurred_after = "2024-01-01",
  occurred_before = "2024-06-30"
)
```

What was recorded at each visit is in `dataValues`. Unpack it the same way:

``` r
visits |>
  dplyr::select(event, occurredAt, dataValues) |>
  tidyr::unnest_longer(dataValues) |>
  tidyr::unnest_wider(dataValues, names_sep = "_")
```

## Get when they joined

``` r
get_enrollments(
  program = "PREnRHSp3be",
  org_units = "IWp9dQGM0bS",
  org_unit_mode = "DESCENDANTS",
  enrolled_after = "2024-01-01"
)
```

## See who is linked

Give one person, one enrolment or one event:

``` r
get_relationships(tracked_entity = "qkU5JI6SQcd")
```

## Only need a count?

Then don't download people at all. Let DHIS2 count:

``` r
get_event_analytics_aggregate(
  program = "PREnRHSp3be",
  stage = "mj1stImcUCi",
  pe %.d% "LAST_12_MONTHS",
  ou %.d% "USER_ORGUNIT"
)
```

There are four of these:

| You want | Visits | Joined |
|---|---|---|
| Totals | [`get_event_analytics_aggregate()`](../../reference/dhis2-analytics/get-event-analytics-aggregate.md) | [`get_enrollment_analytics_aggregate()`](../../reference/dhis2-analytics/get-enrollment-analytics-aggregate.md) |
| A row for each one | [`get_event_analytics()`](../../reference/dhis2-analytics/get-event-analytics.md) | [`get_enrollment_analytics()`](../../reference/dhis2-analytics/get-enrollment-analytics.md) |

> **You get everything**
>
> DHIS2 sends its answers in pages. khisr asks for all of them and joins them, so there's nothing to do. `page_size` only changes how many come at a time.
