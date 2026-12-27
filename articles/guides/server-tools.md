# Maps, SQL views and settings

Get boundaries for a map, run an SQL view, read the data store, and see which version of DHIS2 your server runs.

## Which version is it?

``` r
get_system_info()$version
```

If your code must keep working after an upgrade, stay on one version of the API:

``` r
khis_cred(config_path = "path/to/secret.json", api_version = "40")
```

## Get places for a map

``` r
counties <- get_geo_features(org_units = "LEVEL-2")
```

Each place has a `name` and its `coordinates`: a point for a clinic, and a boundary for a county.

### 1. Keep the clinics

``` r
clinics <- get_geo_features(org_units = c("W6sNfkJcXGC", "LEVEL-5"))
```

### 2. Split the point in two
The coordinates are text, such as `[36.82,-1.29]`. The first number is east to west, the second is north to south:

``` r
point <- "[36.82,-1.29]"

as.numeric(strsplit(gsub("\\[|\\]", "", point), ",")[[1]])
```

```output
[1] 36.82 -1.29
```

### 3. Draw them
Use [leaflet](https://rstudio.github.io/leaflet/) for a map you can move, or [sf](https://r-spatial.github.io/sf/) for one to print.

## Run an SQL view

An SQL view is a question that somebody saved on the server.

``` r
get_sql_views(name %.like% "facility")

get_sql_view_data("the-view-id")
```

If the view asks for something, give it by name:

``` r
get_sql_view_data("the-view-id", variables = c(orgUnit = "W6sNfkJcXGC"))
```

You can only run the views that are shared with you.

## Read the data store

Apps on DHIS2 keep their settings here, in a drawer (a namespace) with labels (keys).

``` r
get_data_store_namespaces()
get_data_store_keys("a-namespace")
get_data_store_value("a-namespace", "a-key")
```

For the settings that only you can see, add `store = "user"`.

## Look at files

``` r
get_file_resources(contentType %.like% "image")
```

This gives each file's name, type and size. It doesn't download the file.

## Who am I?

``` r
khis_display_name()
get_user_profile()
```
