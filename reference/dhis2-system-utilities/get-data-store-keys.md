# Get the Keys in a DHIS2 Data Store Namespace


(Experimental) `get_data_store_keys()` lists the keys stored under a namespace in a DHIS2 instance's key/value data store. See [`get_data_store_namespaces()`](./get-data-store-namespaces.md).

## Usage

```r
get_data_store_keys(
  namespace,
  store = c("system", "user"),
  auth = NULL,
  call = caller_env()
)
```

## Arguments

| Argument | Description |
|---|---|
| `namespace` | A data store namespace, as returned by [`get_data_store_namespaces()`](./get-data-store-namespaces.md). |
| `store` | Optional. `'system'` (default) or `'user'`; see [`get_data_store_namespaces()`](./get-data-store-namespaces.md). |
| `auth` | Optional. The authentication object. |
| `call` | The caller environment. |

## Value

A character vector of keys, or `NULL` if the namespace has none. Confirmed live against a public DHIS2 demo instance.

## See also

[`get_data_store_namespaces()`](./get-data-store-namespaces.md), [`get_data_store_value()`](./get-data-store-value.md).

## Examples

``` r
namespaces <- get_data_store_namespaces()
get_data_store_keys(namespaces[1])
```

```output
[1] "configurations"        "configurationsMaurice" "configurationsTOM"
```
