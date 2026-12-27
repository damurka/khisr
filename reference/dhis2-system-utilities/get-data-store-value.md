# Get a Value from a DHIS2 Data Store


(Experimental) `get_data_store_value()` retrieves the JSON value stored under a namespace/key pair in a DHIS2 instance's key/value data store. See [`get_data_store_namespaces()`](./get-data-store-namespaces.md).

## Usage

```r
get_data_store_value(
  namespace,
  key,
  store = c("system", "user"),
  auth = NULL,
  call = caller_env()
)
```

## Arguments

| Argument | Description |
|---|---|
| `namespace` | A data store namespace, as returned by [`get_data_store_namespaces()`](./get-data-store-namespaces.md). |
| `key` | A key within `namespace`, as returned by [`get_data_store_keys()`](./get-data-store-keys.md). |
| `store` | Optional. `'system'` (default) or `'user'`; see [`get_data_store_namespaces()`](./get-data-store-namespaces.md). |
| `auth` | Optional. The authentication object. |
| `call` | The caller environment. |

## Value

The stored value, parsed from JSON — typically a named list, but shape varies entirely by what the namespace/key holds. Confirmed live against a public DHIS2 demo instance.

## See also

[`get_data_store_namespaces()`](./get-data-store-namespaces.md), [`get_data_store_keys()`](./get-data-store-keys.md).

## Examples

``` r
namespaces <- get_data_store_namespaces()
keys <- get_data_store_keys(namespaces[1])
get_data_store_value(namespaces[1], keys[1])
```
