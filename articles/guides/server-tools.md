# Maps, SQL views and settings

Get boundaries for a map, run an SQL view, read the data store, and see which version of DHIS2 your server runs.

> **The results are from Laos**
>
> They come from DHIS2's demo server, which is set up for Laos. Your server has other places, names and IDs.

## Which version is it?

``` r
get_system_info()$version
```

```output
[1] "2.41.7"
```

If your code must keep working after an upgrade, stay on one version of the API:

``` r
khis_cred(config_path = "path/to/secret.json", api_version = "40")
```

## Get places for a map

``` r
provinces <- get_geo_features(org_units = "LEVEL-2")
provinces[c("name", "coordinates")]
```

```output
# A tibble: 18 × 2
  name                 coordinates                                              
  <chr>                <chr>                                                    
1 01 Vientiane Capital [[[102.8965,18.3056],[102.8929,18.2972],[102.8954,18.293…
2 02 Phongsali         [[[101.7795,22.4992],[101.7851,22.4978],[101.7912,22.496…
3 03 Louangnamtha      [[[100.6388,20.8242],[100.6385,20.823],[100.6358,20.8225…
4 04 Oudomxai          [[[101.7226,19.937],[101.7082,19.9311],[101.6961,19.9173…
5 05 Bokeo             [[[100.6138,20.8433],[100.6145,20.8435],[100.6152,20.843…
# ℹ 13 more rows
```

Each place has a `name` and its `coordinates`: a point for a clinic, and a boundary for a province.

### 1. Keep the clinics

``` r
clinics <- get_geo_features(org_units = c("W6sNfkJcXGC", "LEVEL-4"))
clinics[c("name", "coordinates")]
```

```output
# A tibble: 46 × 2
  name                   coordinates           
  <chr>                  <chr>                 
1 0001 CH Mahosot        [102.61207,17.9601]   
2 0002 CH Mittaphap      [102.625553,18.004958]
3 0003 CH Setthathirath  [102.648519,17.934479]
4 0005 CH Mother & Child [102.61365,17.95977]  
5 0101 DH Chanthabouli   [102.6,17.99]         
# ℹ 41 more rows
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
get_sql_views(name %.like% "events")
```

```output
# A tibble: 3 × 3
  name                                         type  id         
  <chr>                                        <chr> <chr>      
1 [Data] Events by program 202207-202312       QUERY Kdo8i4OktYU
2 [Data] Events by programme and orgunit level QUERY Z4o09qvObZR
3 [Data] Events with start/end dates           QUERY LxULc9IyyIU
```

Then run one by its ID:

``` r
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
```

```output
 [1] "who-dqa"             "bridge"              "CLIMATE_DATA"       
 [4] "bulk-load"           "WHO_ICD11_COD"       "dataQualityTool"    
 [7] "DHIS2_MAPS_APP_CORE" "tracker-capture"     "analytics"          
[10] "Dhis2Transfer"
```

Open a drawer, then read one label:

``` r
get_data_store_keys("a-namespace")
get_data_store_value("a-namespace", "a-key")
```

For the settings that only you can see, add `store = "user"`.

## Look at files

``` r
get_file_resources(contentType %.like% "image")
```

```output
# A tibble: 897 × 4
  name             contentType   contentLength id         
  <chr>            <chr>                 <int> <chr>      
1 icon_2g_negative image/svg+xml          3630 X1BCKkB1jt6
2 icon_2g_outline  image/svg+xml          3992 Cvi9rSwFmQ6
3 icon_2g_positive image/svg+xml          3823 wDM3C5EJkyA
4 icon_3g_negative image/svg+xml          3837 OdfpcgXwTWq
5 icon_3g_outline  image/svg+xml          4193 Mhtg2NvQ7CI
# ℹ 892 more rows
```

This gives each file's name, type and size. It doesn't download the file.

## Who am I?

``` r
khis_display_name()
get_user_profile()
```
