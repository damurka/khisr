# DHIS2 Metadata Helper Functions


These functions simplify retrieving data from specific DHIS2 API endpoints using [`get_metadata()`](./get-metadata.md).

## Usage

```r
get_categories(...)

get_category_combos(...)

get_category_option_combos(...)

get_category_option_group_sets(...)

get_category_option_groups(...)

get_category_options(...)

get_data_element_group_sets(...)

get_data_element_groups(...)

get_data_elements(...)

get_data_sets(...)

get_user_groups(...)

get_indicator_group_sets(...)

get_indicator_groups(...)

get_indicators(...)

get_option_group_sets(...)

get_option_groups(...)

get_option_sets(...)

get_options(...)

get_organisation_unit_groupsets(...)

get_organisation_unit_groups(...)

get_organisation_units(...)

get_organisation_unit_levels(...)

get_dimensions(...)

get_period_types(...)

get_programs(...)

get_program_stages(...)

get_tracked_entity_types(...)

get_tracked_entity_attributes(...)

get_relationship_types(...)

get_user_profile()
```

## Arguments

- `...`: Arguments passed on to [`get_metadata`](./get-metadata.md)

  - `fields`: The specific columns to be returned in the data frame.
  - `retry`: Number of times to retry the API call in case of failure (defaults to 2).
  - `verbosity`: Level of HTTP information to print during the call:

    - 0: No output
    - 1: Show headers
    - 2: Show headers and bodies
    - 3: Show headers, bodies, and CURL status message.
  - `timeout`: Maximum number of seconds to wait for the DHIS2 API response.
  - `call`: The caller environment

## Value

A tibble containing the DHIS2 metadata response.

## See also

[`get_tracked_entities()`](../dhis2-tracker/get-tracked-entities.md), [`get_events()`](../dhis2-tracker/get-events.md), [`get_enrollments()`](../dhis2-tracker/get-enrollments.md) for retrieving tracker data (as opposed to the metadata describing programs, program stages, and tracked entity types/attributes retrieved here).

## Examples

``` r
# Get all organisation units
get_organisation_units()
```

```output
# A tibble: 1,553 × 2
   name                   id         
   <chr>                  <chr>      
 1 0001 CH Mahosot        FV43JisquSm
 2 0002 CH Mittaphap      zZJMzjivp7q
 3 0003 CH Setthathirath  qJzrmj5CTmC
 4 0004 CH Children       OMXmdJKi7m6
 5 0005 CH Mother & Child qpS6qE71yKR
 6 01 Vientiane Capital   W6sNfkJcXGC
 7 0101 Chanthabouli      J41dVMJoZF7
 8 0101 DH Chanthabouli   tHOwpzCvGkC
 9 0102 DH Sikhottabong   x4QB3b50NtR
10 0102 Sikhottabong      VvDJca31fkJ
# ℹ 1,543 more rows
```

``` r
# Get all data elements
get_data_elements()
```

```output
# A tibble: 6,336 × 2
   name                                id         
   <chr>                               <chr>      
 1 AEFI - AEFI outcome                 yRrSDiR5v1M
 2 AEFI - AEFI start date              vNGUuAZA2C2
 3 AEFI - AEFI time                    NyCB1VAOfJd
 4 AEFI - Abdominal pain               T6tsxbKzikz
 5 AEFI - Abscess                      wce39JmsjIK
 6 AEFI - Anaphylaxis                  MkIgCrCTFyE
 7 AEFI - Batch/lot number (Vaccine 1) LNqkAlvGplL
 8 AEFI - Batch/lot number (Vaccine 2) b1rSwGRcY5W
 9 AEFI - Batch/lot number (Vaccine 3) YBnFoNouH6f
10 AEFI - Batch/lot number (Vaccine 4) BHAfwo6JPDa
# ℹ 6,326 more rows
```

``` r
# Get data elements by element ids
get_data_elements(id %.in% c('lYsfXxCw6Qi', 'GxlrIgMyEf4'))
```

```output
# A tibble: 2 × 2
  name                                   id         
  <chr>                                  <chr>      
1 MAL - Malaria confirmed cases reported lYsfXxCw6Qi
2 MAL - Malaria deaths                   GxlrIgMyEf4
```

``` r
# Get datasets by name with the word 'malaria'
get_data_sets(name %.like% 'malaria')
```

```output
# A tibble: 10 × 2
   name                                   id         
   <chr>                                  <chr>      
 1 CH - Malaria (Monthly)                 So0EIjsa4Eq
 2 CH - Malaria (Yearly)                  o2mIRlXxSx2
 3 Malaria annual data                    qNtxTrp56wV
 4 Malaria burden reduction               O34y2Kyxx6P
 5 Malaria cross borders and MMP          e8BAh6eGcNE
 6 Malaria elimination                    VEM58nY22sO
 7 Malaria old records only               F7OVox4TtLP
 8 Malaria stock                          PRiItBuYx0e
 9 Malaria-other related data             wEKWiVnc4Pe
10 SMC - Malaria Seasonal Chemoprevention sDhuv4ESPvN
```

``` r
# Get all tracker programs
get_programs()
```

```output
# A tibble: 30 × 2
   name                                           id         
   <chr>                                          <chr>      
 1 AFI - Acute Febrile Illness                    w0qPtIW0JYu
 2 Adverse events following immunization (AEFI)   EZkN8vYZwjR
 3 Animal Health                                  PREnRHSp3be
 4 Anti-Tuberculosis Drug Resistance Survey (DRS) KYzHf1Ta6C4
 5 Cancer Registry                                AbPGPdlFWqc
 6 Case Based Surveillance                        YcxRnVWkbQ1
 7 Case Surveillance: Mpox (CRF)                  OdZCeLEJUya
 8 Case surveillance: Mpox (CIF)                  i1IBpapRGYk
 9 Cause of death (registration)                  ogrOUKoSaWA
10 EIR - Mpox Immunization registry               kFlCUSPV9mH
# ℹ 20 more rows
```
