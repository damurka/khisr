# Sign in

Sign in to a DHIS2 server from R with a file, a token or a password, and keep them out of your code.

khisr signs in to DHIS2 as you, and sees what you can see. You need an account on the server.

#### A file (best)

Your password stays out of your code.

### 1. Make a file called secret.json

```json {secret.json}
{
  "credentials": {
    "username": "your-username",
    "password": "your-password",
    "server": "https://dhis2.example.org"
  }
}
```

### 2. Tell khisr where it is

```r
library(khisr)
khis_cred(config_path = "path/to/secret.json")
```

#### A token

A token is a password for scripts. You can turn it off without changing your own, so it's best for anything that runs by itself.

Make one in your DHIS2 account settings, then put it in the file:

```json {secret.json}
{
  "credentials": {
    "token": "d2pat_...",
    "server": "https://dhis2.example.org"
  }
}
```

A token takes the place of the name and password. You can't use both.

#### In the code

Fine for a quick try. Take it out before you share the file.

```r
khis_cred(
  username = "your-username",
  password = "your-password",
  server = "https://dhis2.example.org"
)
```

> **Don't put secret.json on GitHub**
>
> Anyone who finds it can sign in as you. In a project that uses Git, add it to `.gitignore`:
>
> ```r
> usethis::use_git_ignore("secret.json")
> ```

## Check that it worked

[`khis_cred()`](../../reference/authorization-credentials/khis-cred.md) asks the server who you are. If the details are wrong, it stops and says why. To see who you're signed in as, and where:

```r
khis_display_name()
khis_base_url()
```

## The address of the server

Use the address you see before `/dhis-web-…` or `/apps`:

| You see | Use |
|---|---|
| `https://dhis2.example.org/dhis-web-dashboard` | `https://dhis2.example.org` |
| `https://example.org/hmis/dhis-web-login` | `https://example.org/hmis` |

## On another computer

For a report that runs by itself, keep the token in the computer's settings, and read it from there:

```r
khis_cred(
  token = Sys.getenv("DHIS2_TOKEN"),
  server = "https://dhis2.example.org"
)
```

**On GitHub Actions**

Add a repository secret called `DHIS2_TOKEN`, then pass it to the step that runs R:

```yaml
- name: Make the report
  run: Rscript report.R
  env:
    DHIS2_TOKEN: ${{ secrets.DHIS2_TOKEN }}
```

## Change to another server

khisr is signed in to one server at a time. To change, sign in again:

```r
khis_cred(config_path = "kenya.json")
kenya <- get_organisation_units(level %.eq% 1)

khis_cred(config_path = "laos.json")
laos <- get_organisation_units(level %.eq% 1)
```

## Sign out

```r
khis_cred_clear()
```

khisr also forgets you when R closes.
