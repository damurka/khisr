# Retrieve the Configured Username


This function returns the username from the configured credentials. If an auth object is provided, it retrieves the username from that object. Otherwise, it retrieves the username from the global auth object.

## Usage

```r
khis_username(auth = NULL)
```

## Arguments

| Argument | Description |
|---|---|
| `auth` | (Optional) An auth object. If not provided, the function will retrieve the username from the global auth credentials. |

## Value

The username as a string, or `NULL` if no credentials are available, or if the credentials were set with `token` rather than `username`/`password` (see [`khis_cred()`](./khis-cred.md)).

## See also

Other credential functions: [`khis_api_version`](./khis-api-version.md)`()`, [`khis_base_url`](./khis-base-url.md)`()`, [`khis_cred`](./khis-cred.md)`()`, [`khis_cred_clear`](./khis-cred-clear.md)`()`, [`khis_display_name`](./khis-display-name.md)`()`, [`khis_has_cred`](./khis-has-cred.md)`()`

## Examples

```r title="Not run"
    # Set the credentials using global .auth object
    khis_cred(username = 'DHIS2 username',
              password = 'DHIS2 password',
              server = 'https://<dhis2-instance>')

    # View the username (expect 'DHIS2 username')
    khis_username()

    # Clear credentials
    khis_cred_clear()

    # View the username (expect 'NULL')
    khis_username()
```
