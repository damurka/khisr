# Find names and IDs

DHIS2 knows everything by an ID. Search for data elements, places and data sets by name, and get the IDs that khisr's other functions ask for.

DHIS2 gives everything an ID, such as `lYsfXxCw6Qi`. You find IDs by searching for names.

### 1. Choose a function
There's one for each kind of thing: [`get_data_elements()`](../../reference/dhis2-metadata/metadata-helpers.md), [`get_organisation_units()`](../../reference/dhis2-metadata/metadata-helpers.md), [`get_data_sets()`](../../reference/dhis2-metadata/metadata-helpers.md), and [about 25 more](#every-search-function).

### 2. Say what you're looking for

``` r
malaria <- get_data_elements(name %.like% "malaria")
```

### 3. Use the IDs
You get a table with an `id` and a `name`:

``` r
get_analytics(
  dx %.d% malaria$id,
  pe %.d% "LAST_YEAR",
  ou %.d% "USER_ORGUNIT"
)
```

> **Look before you use it all**
>
> A search for "malaria" can find a hundred data elements. Look at the table first, and keep the rows you want.

## Ways to match

| You want | Write |
|---|---|
| Exactly this | `name %.eq% "Nairobi"` |
| These letters, anywhere | `name %.like% "malaria"` |
| The start | `name %.^like% "MAL"` |
| The end | `name %.like$% "deaths"` |
| One from a list | `id %.in% c("lYsfXxCw6Qi", "GxlrIgMyEf4")` |
| Not this | `name %.ne% "Test"` |
| More than, or less than | `level %.gt% 2`, `level %.lt% 4` |
| Has nothing in it | `metadata_filter("code", "null", NULL)` |

`%.like%` doesn't mind capital letters. For exact capitals, use `%.Like%`. [Every operator](https://khisr.damurka.com/reference/dhis2-metadata/metadata-filter.md)

## More than one rule

Separate them with commas. A result has to match all of them:

``` r
get_organisation_units(
  level %.eq% 2,
  name %.like% "north"
)
```

## Look inside something else

A dot reaches into what something belongs to. Data elements in any group with "malaria" in its name:

``` r
get_data_elements(dataElementGroups.name %.like% "malaria")
```

The places inside one county:

``` r
get_organisation_units(parent.id %.eq% "W6sNfkJcXGC")
```

## Get more columns

You get `id` and `name`. Ask for others with `fields`:

``` r
get_organisation_units(
  level %.eq% 2,
  fields = c("id", "name", "code", "openingDate")
)
```

Use `fields = ":all"` to see everything there is.

**What does a filter look like to DHIS2?**

Each one becomes a small piece of text. You can see it without signing in:

``` r
name %.like% "malaria"
```

```output
<spliced>
$filter
[1] "name:ilike:malaria"
```

## Every search function

#### Data

| You want | Use |
|---|---|
| Data elements | [`get_data_elements()`](../../reference/dhis2-metadata/metadata-helpers.md) |
| Their groups | [`get_data_element_groups()`](../../reference/dhis2-metadata/metadata-helpers.md) |
| Indicators | [`get_indicators()`](../../reference/dhis2-metadata/metadata-helpers.md) |
| Data sets | [`get_data_sets()`](../../reference/dhis2-metadata/metadata-helpers.md) |
| Age groups, sex and other splits | [`get_category_option_combos()`](../../reference/dhis2-metadata/metadata-helpers.md) |

#### Places

| You want | Use |
|---|---|
| Counties, clinics and other places | [`get_organisation_units()`](../../reference/dhis2-metadata/metadata-helpers.md) |
| Names of the levels | [`get_organisation_unit_levels()`](../../reference/dhis2-metadata/metadata-helpers.md) |
| Groups, such as private clinics | [`get_organisation_unit_groups()`](../../reference/dhis2-metadata/metadata-helpers.md) |
| Sets of groups | [`get_organisation_unit_groupsets()`](../../reference/dhis2-metadata/metadata-helpers.md) |

#### Programmes

| You want | Use |
|---|---|
| Programmes | [`get_programs()`](../../reference/dhis2-metadata/metadata-helpers.md) |
| Their stages | [`get_program_stages()`](../../reference/dhis2-metadata/metadata-helpers.md) |
| Kinds of tracked things | [`get_tracked_entity_types()`](../../reference/dhis2-metadata/metadata-helpers.md) |
| What's recorded about them | [`get_tracked_entity_attributes()`](../../reference/dhis2-metadata/metadata-helpers.md) |

#### Anything else

[`get_metadata()`](../../reference/dhis2-metadata/get-metadata.md) takes the name DHIS2 uses for it:

``` r
get_metadata("dashboards", name %.like% "malaria")
```

[See them all](https://khisr.damurka.com/reference/dhis2-metadata/metadata-helpers.md)
