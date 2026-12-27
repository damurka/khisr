# Get Metadata from a DHIS2 Instance


`get_metadata` retrieves metadata for a specified endpoint of a DHIS2 instance.

## Usage

```r
get_metadata(
  endpoint,
  ...,
  fields = c("id", "name"),
  retry = 2,
  verbosity = 0,
  timeout = 60,
  call = caller_env()
)
```

## Arguments

- `endpoint`: The DHIS2 API endpoint for the metadata of interest (e.g., `dataElements`, `organisationUnits` endpoints).
- `...`: One or more [`metadata_filter()`](./metadata-filter.md) parameters in key-value pairs.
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

## Examples

``` r
# Get the categories metadata
get_metadata('categories')

# Get the datasets metadata with fields 'id,name,organisationUnits' and filter
# only the datasets with id 'VEM58nY22sO'
get_metadata('dataSets',
             fields = 'id,name,organisationUnits[id,name,path]',
             id %.eq% 'VEM58nY22sO')

# Get data elements filtered by dataElementGroups id
get_metadata('dataElements',
             dataElementGroups.id %.eq% 'WdtYaV7o8QV',
             fields = ':all')
```
