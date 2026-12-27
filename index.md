# DHIS2 data in R

khisr is an R package that gets data from any DHIS2 server. Ask for what, when and where, and get a tidy table.

## Ask DHIS2 a question. Get a **tidy table**.

khisr gets data from any DHIS2 server into R, ready for dplyr and ggplot2.

- [Get started](https://khisr.damurka.com/articles/khisr.md)
- [See the functions](https://khisr.damurka.com/reference.md)

![A call to get_analytics() that names what, when and where, and the table it returns, with a column for each](https://khisr.damurka.com/images/question.svg)

## Every question has three parts

- **What** Data elements and indicators, such as malaria cases. In code: `dx`
- **When** A month, a year, or words such as `LAST_YEAR`. In code: `pe`
- **Where** A country, a province or one clinic. In code: `ou`

Put a part after `%.d%` to get a column for it. Put it after `%.f%` to only filter by it.

[More on what, when and where](https://khisr.damurka.com/articles/start-here/data-dimensions.md)

## Your first table

### 1. Install it
```r
install.packages("khisr")
library(khisr)
```

### 2. Sign in to your server
```r
khis_cred(config_path = "path/to/secret.json")
```

The file keeps your password out of your scripts. You can also use [a token](https://khisr.damurka.com/articles/start-here/set-your-credentials.md).

### 3. Find what you need
```r
provinces <- get_organisation_units(level %.eq% "2")

malaria <- get_data_elements(name %.like% "malaria")
```

### 4. Ask
```r
get_analytics(
  dx %.d% malaria$id,
  pe %.d% "LAST_YEAR",
  ou %.d% provinces$id
)
```

## What do you want to get?

| You want | Use |
|---|---|
| Totals by place and period | [`get_analytics()`](./reference/dhis2-analytics/get-analytics.md) |
| The values as they were typed in | [`get_data_value_sets()`](./reference/dhis2-analytics/get-data-value-sets.md) |
| People, their visits and programmes | [`get_tracked_entities()`](./reference/dhis2-tracker/get-tracked-entities.md), [`get_events()`](./reference/dhis2-tracker/get-events.md) |
| Values that look wrong | [`get_analytics_outliers()`](./reference/dhis2-analytics/get-analytics-outliers.md) |
| Which clinics have reported | [`get_complete_data_set_registrations()`](./reference/dhis2-analytics/get-complete-data-set-registrations.md) |
| Names and IDs | [`get_metadata()`](./reference/dhis2-metadata/get-metadata.md) |

## Read more

- [Find names and IDs](https://khisr.damurka.com/articles/start-here/find-names-and-ids.md): Search DHIS2 for what you need.
- [Recipes](https://khisr.damurka.com/articles/guides/recipes.md): Ready-made questions to copy.
- [Tables with names](https://khisr.damurka.com/articles/guides/by-level.md): Counties and clinics, named for you.
- [Data about people](https://khisr.damurka.com/articles/guides/tracker.md): Patients, enrolments and visits.
- [Check the data](https://khisr.damurka.com/articles/guides/check-data-quality.md): Who reported, and what looks wrong.
- [Fix a problem](https://khisr.damurka.com/articles/help/problems.md): What the messages mean.
