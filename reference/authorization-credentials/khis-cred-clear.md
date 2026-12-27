# Clear the Credentials from Memory


This function clears the DHIS2 credentials from memory. If an auth object is provided, it clears the credentials from that object. If no `auth` object is provided, it clears the global auth credentials.

## Usage

```r
khis_cred_clear(auth = NULL)
```

## Arguments

| Argument | Description |
|---|---|
| `auth` | (Optional) An authentication object from which to clear credentials. If not provided, the credentials in the global auth object will be cleared. |

## Value

No return value, called for side effects.

## See also

Other credential functions: [`khis_api_version`](./khis-api-version.md)`()`, [`khis_base_url`](./khis-base-url.md)`()`, [`khis_cred`](./khis-cred.md)`()`, [`khis_display_name`](./khis-display-name.md)`()`, [`khis_has_cred`](./khis-has-cred.md)`()`, [`khis_username`](./khis-username.md)`()`

## Examples

```r title="Not run"
# Clear credentials from the global .auth object
khis_cred_clear()
```
