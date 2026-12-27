---
title: DHIS2 data in R
sidebar_label: khisr
description: khisr is an R package that gets data from any DHIS2 server. Ask for what, when and where, and get a tidy table.
---

:::hero Ask DHIS2 a question. Get a **tidy table**.
khisr gets data from any DHIS2 server into R, ready for dplyr and ggplot2.

:::buttons
- [Get started](articles/khisr.md)
- [See the functions](reference/index.md)
:::

![A call to get_analytics() that names what, when and where, and the table it returns, with a column for each](/images/question.svg)
:::

## Every question has three parts

:::facts
- **What** Data elements and indicators, such as malaria cases. In code: `dx`
- **When** A month, a year, or words such as `LAST_YEAR`. In code: `pe`
- **Where** A country, a province or one clinic. In code: `ou`
:::

Put a part after `%.d%` to get a column for it. Put it after `%.f%` to only filter by it.

[More on what, when and where](articles/start-here/data-dimensions.md)

## Your first table

:::steps
### Install it
```r
install.packages("khisr")
library(khisr)
```

### Sign in to your server
```r
khis_cred(config_path = "path/to/secret.json")
```

The file keeps your password out of your scripts. You can also use [a token](articles/start-here/set-your-credentials.md).

### Find what you need
```r
provinces <- get_organisation_units(level %.eq% "2")

malaria <- get_data_elements(name %.like% "malaria")
```

### Ask
```r
get_analytics(
  dx %.d% malaria$id,
  pe %.d% "LAST_YEAR",
  ou %.d% provinces$id
)
```
:::

## What do you want to get?

| You want | Use |
|---|---|
| Totals by place and period | `get_analytics()` |
| The values as they were typed in | `get_data_value_sets()` |
| People, their visits and programmes | `get_tracked_entities()`, `get_events()` |
| Values that look wrong | `get_analytics_outliers()` |
| Which clinics have reported | `get_complete_data_set_registrations()` |
| Names and IDs | `get_metadata()` |

## Read more

:::cards
- :icon[search] [Find names and IDs](articles/start-here/find-names-and-ids.md): Search DHIS2 for what you need.
- :icon[code] [Recipes](articles/guides/recipes.md): Ready-made questions to copy.
- :icon[layers] [Tables with names](articles/guides/by-level.md): Counties and clinics, named for you.
- :icon[users] [Data about people](articles/guides/tracker.md): Patients, enrolments and visits.
- :icon[check] [Check the data](articles/guides/check-data-quality.md): Who reported, and what looks wrong.
- :icon[help] [Fix a problem](articles/help/problems.md): What the messages mean.
:::
