# Find names and IDs

DHIS2 knows everything by an ID. Search for data elements, places and data sets by name, and get the IDs that khisr's other functions ask for.

DHIS2 gives everything an ID, such as `lYsfXxCw6Qi`. You find IDs by searching for names.

> **The results are from Laos**
>
> They come from DHIS2's demo server, which is set up for Laos. Your server has other places, names and IDs.

### 1. Choose a function
There's one for each kind of thing: [`get_data_elements()`](../../reference/dhis2-metadata/metadata-helpers.md), [`get_organisation_units()`](../../reference/dhis2-metadata/metadata-helpers.md), [`get_data_sets()`](../../reference/dhis2-metadata/metadata-helpers.md), and [about 25 more](#every-search-function).

### 2. Say what you're looking for

``` r
malaria <- get_data_elements(name %.like% "malaria")
malaria
```

```output
# A tibble: 100 × 2
  name                                                                     id   
  <chr>                                                                    <chr>
1 AFI - Any antimicrobial medications (ex: antibiotics, antimalarials) ta… hdJq…
2 CH119b - Febrile cases of malaria                                        AJhP…
3 CH120b - Suspected cases of malaria                                      AWo1…
4 CH120b - Suspected cases of malaria atypique                             OUWs…
5 CH121 - Confirmed malaria cases                                          lYX5…
# ℹ 95 more rows
```

### 3. Keep the ones you want
You get a table with an `id` and a `name`. Keep the rows you need:

``` r
cases <- subset(malaria, name == "MAL - Malaria confirmed cases reported")
```

### 4. Use the IDs

``` r
get_analytics(
  dx %.d% cases$id,
  pe %.d% "LAST_YEAR",
  ou %.d% "USER_ORGUNIT"
)
```

```output
# A tibble: 1 × 4
  dx          pe    ou          value
  <chr>       <chr> <chr>       <dbl>
1 lYsfXxCw6Qi 2025  IWp9dQGM0bS  9653
```

> **Look before you use it all**
>
> A search for "malaria" can find a hundred data elements. Some hold text or dates, and DHIS2 stops with an error if you ask it to add those up.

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
  name %.like% "vien"
)
```

```output
# A tibble: 2 × 2
  name                 id         
  <chr>                <chr>      
1 01 Vientiane Capital W6sNfkJcXGC
2 10 Vientiane         quFXhkOJGB4
```

## Look inside something else

A dot reaches into what something belongs to. Data elements in any group with "malaria" in its name:

``` r
get_data_elements(dataElementGroups.name %.like% "malaria")
```

```output
# A tibble: 316 × 2
  name                                                            id         
  <chr>                                                           <chr>      
1 CH113a - Children (0-4 y) reporting fever in the last two weeks hzstN9blpky
2 CH114 - Households with at least one ITN                        gRT7NXBCkbB
3 CH115a - Households with at least one ITN for every two persons xjGwK4DRHxh
4 CH115b - Total individuals who live in the household            mn8VQbAjlFU
5 CH116a - People sleeping under an ITN the previous night        UXCgJMwfQiG
# ℹ 311 more rows
```

The places inside one province:

``` r
get_organisation_units(parent.id %.eq% "W6sNfkJcXGC")
```

```output
# A tibble: 9 × 2
  name              id         
  <chr>             <chr>      
1 0101 Chanthabouli J41dVMJoZF7
2 0102 Sikhottabong VvDJca31fkJ
3 0103 Xaisettha    wQkVGahF58I
4 0104 Sisattanak   utPJtI4qYl7
5 0105 Naxaythong   C9ncRif5rMV
# ℹ 4 more rows
```

## Get more columns

You get `id` and `name`. Ask for others with `fields`:

``` r
get_organisation_units(
  level %.eq% 2,
  fields = c("id", "name", "code", "openingDate")
)
```

```output
# A tibble: 18 × 4
  code      name                 openingDate             id         
  <chr>     <chr>                <chr>                   <chr>      
1 ASILAO001 01 Vientiane Capital 1899-12-29T00:00:00.000 W6sNfkJcXGC
2 ASILAO002 02 Phongsali         1899-12-28T00:00:00.000 YvLOmtTQD6b
3 ASILAO003 03 Louangnamtha      1899-12-28T00:00:00.000 XKGgynPS1WZ
4 ASILAO004 04 Oudomxai          1899-12-28T00:00:00.000 rO2RVJWHpCe
5 ASILAO005 05 Bokeo             1899-12-28T00:00:00.000 FRmrFTE63D0
# ℹ 13 more rows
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

```output
# A tibble: 9 × 2
  name                                 id         
  <chr>                                <chr>      
1 CCH - Climate and Malaria            nwZvNZUmL4Z
2 CH - Malaria                         SQjBPVPqwSL
3 MAL - 1.Malaria Burden Reduction     sLldHZZgnFx
4 MAL - 10. Malaria District Dashboard fTOjKqgqMdO
5 MAL - 3.Malaria Maps                 VUUrmGS7x42
# ℹ 4 more rows
```

[See them all](https://khisr.damurka.com/reference/dhis2-metadata/metadata-helpers.md)
