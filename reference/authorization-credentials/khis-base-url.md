# Retrieve the Configured DHIS2 API Base URL


This function returns the base URL for the DHIS2 API from the provided auth object, or falls back to the global auth credentials if `auth` is not provided.

## Usage

```r
khis_base_url(auth = NULL)
```

## Arguments

| Argument | Description |
|---|---|
| `auth` | (Optional) An auth object containing the DHIS2 credentials. If not provided, the function retrieves the base URL from the global auth object. |

## Value

The DHIS2 base URL as a string, or `NULL` if no credentials are available.

## See also

Other credential functions: [`khis_api_version`](./khis-api-version.md)`()`, [`khis_cred`](./khis-cred.md)`()`, [`khis_cred_clear`](./khis-cred-clear.md)`()`, [`khis_display_name`](./khis-display-name.md)`()`, [`khis_has_cred`](./khis-has-cred.md)`()`, [`khis_username`](./khis-username.md)`()`

## Examples

```r title="Not run"
    # Set the credentials using the global .auth object
    khis_cred(username = 'DHIS2 username',
              password = 'DHIS2 password',
              server = 'https://<dhis2-instance>')

    # Retrieve the DHIS2 instance API base URL (expect 'https://<dhis2-instance>')
    khis_base_url()

    # Clear credentials
    khis_cred_clear()

    # Retrieve the base URL again (expect 'NULL')
    khis_base_url()
```
