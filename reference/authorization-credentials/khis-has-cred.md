# Check if DHIS2 Credentials are Available


This function checks whether valid credentials are available either in the provided auth object or in the global auth credentials object.

## Usage

```r
khis_has_cred(auth = NULL)
```

## Arguments

| Argument | Description |
|---|---|
| `auth` | (Optional) An auth object containing DHIS2 credentials. If not provided, the function will check the global auth object for credentials. |

## Value

A boolean value indicating whether valid credentials are available.

## See also

Other credential functions: [`khis_api_version`](./khis-api-version.md)`()`, [`khis_base_url`](./khis-base-url.md)`()`, [`khis_cred`](./khis-cred.md)`()`, [`khis_cred_clear`](./khis-cred-clear.md)`()`, [`khis_display_name`](./khis-display-name.md)`()`, [`khis_username`](./khis-username.md)`()`

## Examples

```r title="Not run"
    # Set the credentials using global .auth object
    khis_cred(username = 'DHIS2 username',
              password = 'DHIS2 password',
              server = 'https://<dhis2-instance>')

    # Check if credentials are available. Should return TRUE
    khis_has_cred()

    # Clear global credentials
    khis_cred_clear()

    # Check if credentials are available. Should return FALSE
    khis_has_cred()
```
