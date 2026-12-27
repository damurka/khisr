# Fix a problem

What khisr's messages mean, why a table comes back empty, and how to make a slow question faster.

## Messages

**Missing credentials**

You haven't signed in since R started. Run [`khis_cred()`](../../reference/authorization-credentials/khis-cred.md) again. [Sign in](https://khisr.damurka.com/articles/start-here/set-your-credentials.md)

**Failed to retrieve user profile, or 401**

khisr couldn't sign in. DHIS2 doesn't accept your name, password or token. Check:

- That you can sign in to the website with them
- That your account isn't locked
- That a token hasn't run out
- The `server` address

**403, or not authorised**

You're signed in, but not allowed to see this. Ask the people who run your server.

**409, or Conflict**

Something in the question is wrong or missing. It's often an ID that isn't on this server, or a question with no place or period.

**Unsupported content type 'text/html'**

A web page came back in place of data. Usually the `server` address is wrong. Use the address before `/api` or `/dhis-web-…`:

```r
khis_cred(config_path = "path/to/secret.json")
khis_base_url()
```

**502 or 504, or a timeout**

The question was too big for the server. [Make it smaller](#its-slow)

## The table is empty

Change one thing at a time:

### 1. Try a time you know has data
Use a whole year, such as `pe %.d% "2023"`.

### 2. Try the top of the tree
Use `ou %.d% "USER_ORGUNIT"`. If that works, the place is the problem.

### 3. Check the ID

``` r
get_data_elements(id %.eq% "lYsfXxCw6Qi")
```

An ID from one country's server doesn't work on another's.

### 4. Look at what was typed in
DHIS2 works out its totals overnight. Today's numbers may only be in [`get_data_value_sets()`](../../reference/dhis2-analytics/get-data-value-sets.md).

## It's slow

- Ask for one year at a time, then join them with [`dplyr::bind_rows()`](https://cran.r-project.org/web/packages/dplyr/refman/dplyr.html#topic+bind_rows)
- Ask for counties, not clinics
- Use `%.f%` for anything you don't need a column for
- Wait longer: add `timeout = 300`
- Try more times: add `retry = 5`
- [Save the answer](https://khisr.damurka.com/articles/guides/recipes.md#ask-once-use-it-all-day), and read it back

One year at a time looks like this:

``` r
years <- 2020:2024

cases <- lapply(years, function(year) {
  get_analytics(
    dx %.d% "lYsfXxCw6Qi",
    pe %.d% paste0(year, sprintf("%02d", 1:12)),
    ou %.d% "LEVEL-3"
  )
}) |>
  dplyr::bind_rows()
```

## See what's being sent

``` r
get_analytics(
  dx %.d% "lYsfXxCw6Qi",
  pe %.d% "LAST_YEAR",
  ou %.d% "USER_ORGUNIT",
  verbosity = 1
)
```

Your password and token aren't shown.

## Too many messages

``` r
options(khis_quiet = TRUE)
```

For one piece of code only, use [`with_khis_quiet()`](../../reference/authorization-credentials/khisr-configuration.md):

``` r
with_khis_quiet(
  khis_cred(config_path = "path/to/secret.json")
)
```

## Still stuck?

[Open an issue](https://github.com/damurka/khisr/issues) with the message and your code. Leave out your password, your token, and anything about patients.
