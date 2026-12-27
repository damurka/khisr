# Retrieve the Configured Display Name


This function returns the display name from the configured profile in the provided auth object. If `auth` is not provided, it falls back to the global auth credentials.

## Usage

```r
khis_display_name(auth = NULL)
```

## Arguments

| Argument | Description |
|---|---|
| `auth` | (Optional) An auth object containing DHIS2 credentials. If not provided, the function retrieves the display name from the global auth object. |

## Value

The display name as a string, or `NULL` if no profile or display name is available.

## See also

Other credential functions: [`khis_api_version`](./khis-api-version.md)`()`, [`khis_base_url`](./khis-base-url.md)`()`, [`khis_cred`](./khis-cred.md)`()`, [`khis_cred_clear`](./khis-cred-clear.md)`()`, [`khis_has_cred`](./khis-has-cred.md)`()`, [`khis_username`](./khis-username.md)`()`

## Examples

```r title="Not run"
    # Set the credentials using global .auth object
    khis_cred(username = 'DHIS2 username',
              password = 'DHIS2 password',
              server = 'https://<dhis2-instance>')

    # Retrieve the display name from the global .auth profile
    khis_display_name()

    # Clear credentials
    khis_cred_clear()

    # Retrieve the display name again (expect 'NULL')
    khis_display_name()
```
