# Get data about people

Get patients, the programmes they joined and each of their visits from DHIS2 Tracker, and unpack them into ordinary tables.

[`get_analytics()`](../../reference/dhis2-analytics/get-analytics.md) gives totals. DHIS2 Tracker keeps a record for each person, and these functions read it.

> **These are patients' records**
>
> They can have names, phone numbers and test results. Only take what you need, keep it safe, and never put it on GitHub.

> **The results are from Laos**
>
> They come from DHIS2's demo server, which is set up for Laos. Your server has other places, names and IDs.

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
Search by its name, or by its ID as here:

``` r
get_programs(id %.eq% "PREnRHSp3be")
```

```output
# A tibble: 1 × 2
  name          id         
  <chr>         <chr>      
1 Animal Health PREnRHSp3be
```

In the programme used here, the people are farmers.

### 2. Say where

``` r
people <- get_tracked_entities(
  program = "PREnRHSp3be",
  org_units = "IWp9dQGM0bS",
  org_unit_mode = "DESCENDANTS",
  fields = c("trackedEntity", "orgUnit", "attributes")
)
people
```

```output
# A tibble: 270 × 3
  trackedEntity orgUnit     attributes
  <chr>         <chr>       <list>    
1 qkU5JI6SQcd   NRcrkSgDX5G <list [3]>
2 ytRUQrTYLFz   QoGeggHGC30 <list [3]>
3 xIOlpNNRcNY   o0Q54FVyIzn <list [3]>
4 MNUPROje7ZP   wQUe9Hl9pDP <list [3]>
5 rlTI0qJF8fl   mNaSC8nPj12 <list [3]>
# ℹ 265 more rows
```

`DESCENDANTS` means this place and everything under it. Without `attributes` in `fields`, you get the people but not what's recorded about them.

### 3. Unpack what's recorded
`attributes` holds a small list for each person. This makes a row for each thing recorded:

``` r
recorded <- people |>
  dplyr::select(trackedEntity, attributes) |>
  tidyr::unnest_longer(attributes) |>
  tidyr::unnest_wider(attributes, names_sep = "_")
```

The answers are in `attributes_value`. They're about people, so this page only counts them:

``` r
dplyr::count(recorded, attributes_displayName)
```

```output
# A tibble: 3 × 2
  attributes_displayName        n
  <chr>                     <int>
1 AH_EBS - Coordinates        270
2 AH_EBS - Name of Farmer     270
3 AH_EBS - Observation date   270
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

```output
# A tibble: 14 × 6
  trackedEntity trackedEntityType createdAt           updatedAt orgUnit inactive
  <chr>         <chr>             <chr>               <chr>     <chr>   <lgl>   
1 qkU5JI6SQcd   DnxQe1mgmlp       2024-06-06T10:40:2… 2024-06-… NRcrkS… FALSE   
2 rlTI0qJF8fl   DnxQe1mgmlp       2024-06-06T10:40:2… 2024-06-… mNaSC8… FALSE   
3 ow3NYeivTmA   DnxQe1mgmlp       2024-06-06T10:40:1… 2024-06-… TrLWwZ… FALSE   
4 nVFxmlsEe2C   DnxQe1mgmlp       2024-06-06T10:40:1… 2024-06-… ffPkUZ… FALSE   
5 HFvCo7hLJ8v   DnxQe1mgmlp       2024-06-06T10:40:1… 2024-06-… ZRmoIn… FALSE   
# ℹ 9 more rows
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
  occurred_after = "2026-01-01",
  occurred_before = "2026-06-30"
)
visits
```

```output
# A tibble: 196 × 8
  event    status program programStage orgUnit occurredAt scheduledAt dataValues
  <chr>    <chr>  <chr>   <chr>        <chr>   <chr>      <chr>       <list>    
1 xvCo6cX… COMPL… PREnRH… Lp3XW1E8MzH  vTJs4r… 2026-05-1… 2027-06-06… <list>    
2 w4udXXm… COMPL… PREnRH… Lp3XW1E8MzH  hfVWi2… 2026-06-0… 2027-06-06… <list>    
3 viu095e… COMPL… PREnRH… mj1stImcUCi  NRcrkS… 2026-05-2… 2027-06-06… <list [2]>
4 uBJLb8Y… COMPL… PREnRH… AIMTIOnbpFH  aJOpUu… 2026-03-2… 2027-06-06… <list [8]>
5 sqnEaDj… COMPL… PREnRH… AIMTIOnbpFH  QoGegg… 2026-03-3… 2027-06-06… <list [8]>
# ℹ 191 more rows
```

What was recorded at each visit is in `dataValues`. Unpack it the same way:

``` r
answers <- visits |>
  dplyr::select(event, occurredAt, dataValues) |>
  tidyr::unnest_longer(dataValues) |>
  tidyr::unnest_wider(dataValues, names_sep = "_")

dplyr::count(answers, dataValues_dataElement)
```

```output
# A tibble: 34 × 2
  dataValues_dataElement     n
  <chr>                  <int>
1 CYkkhONdY2Z               47
2 Cx8LaU8Ovsd               57
3 DGbRaEYPnG8               57
4 EHBxkxsYTWb               57
5 G1XBz9Yi0O6               47
# ℹ 29 more rows
```

## Get when they joined

``` r
get_enrollments(
  program = "PREnRHSp3be",
  org_units = "IWp9dQGM0bS",
  org_unit_mode = "DESCENDANTS",
  enrolled_after = "2026-01-01"
)
```

```output
# A tibble: 270 × 7
  enrollment  trackedEntity program     status orgUnit     enrolledAt occurredAt
  <chr>       <chr>         <chr>       <chr>  <chr>       <chr>      <chr>     
1 VszQ0IsJ2xP qkU5JI6SQcd   PREnRHSp3be ACTIVE NRcrkSgDX5G 2026-05-1… 2026-06-0…
2 M8y3vuRdb6G ytRUQrTYLFz   PREnRHSp3be ACTIVE QoGeggHGC30 2026-03-0… 2026-06-0…
3 PBojRJ4RrlW xIOlpNNRcNY   PREnRHSp3be ACTIVE o0Q54FVyIzn 2026-06-2… 2026-06-0…
4 mx2PqVG8Thp MNUPROje7ZP   PREnRHSp3be ACTIVE wQUe9Hl9pDP 2026-10-1… 2026-06-0…
5 km3HmjIcA6P rlTI0qJF8fl   PREnRHSp3be ACTIVE mNaSC8nPj12 2026-05-0… 2026-06-0…
# ℹ 265 more rows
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

```output
# A tibble: 12 × 3
  pe     ou          value
  <chr>  <chr>       <dbl>
1 202608 IWp9dQGM0bS    23
2 202601 IWp9dQGM0bS     3
3 202612 IWp9dQGM0bS    60
4 202603 IWp9dQGM0bS     9
5 202604 IWp9dQGM0bS     7
# ℹ 7 more rows
```

There are four of these:

| You want | Visits | Joined |
|---|---|---|
| Totals | [`get_event_analytics_aggregate()`](../../reference/dhis2-analytics/get-event-analytics-aggregate.md) | [`get_enrollment_analytics_aggregate()`](../../reference/dhis2-analytics/get-enrollment-analytics-aggregate.md) |
| A row for each one | [`get_event_analytics()`](../../reference/dhis2-analytics/get-event-analytics.md) | [`get_enrollment_analytics()`](../../reference/dhis2-analytics/get-enrollment-analytics.md) |

> **You get everything**
>
> DHIS2 sends its answers in pages. khisr asks for all of them and joins them, so there's nothing to do. `page_size` only changes how many come at a time.
