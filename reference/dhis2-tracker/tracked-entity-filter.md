# Tracked Entity Attribute Filter


Formats a filter on a tracked entity attribute for the DHIS2 Tracker API's `trackedEntities` endpoint, in the `attribute:operator:value` form it expects. This is a separate, smaller operator set from [`metadata_filter()`](../dhis2-metadata/metadata-filter.md) — the two are not interchangeable, and the `in` operator uses a different value-joining convention (semicolons, no brackets).

## Usage

```r
tracked_entity_filter(attribute, operator, values, call = caller_env())

attribute %.teq% values

attribute %.tne% values

attribute %.tgt% values

attribute %.tge% values

attribute %.tlt% values

attribute %.tle% values

attribute %.tlike% values

attribute %.tsw% values

attribute %.tew% values

attribute %.tin% values
```

## Arguments

| Argument | Description |
|---|---|
| `attribute` | The tracked entity attribute id to filter on. |
| `operator` | The comparison operator to apply. |
| `values` | The value(s) to compare against. Not required for `null` and `!null`. |
| `call` | The caller environment. |

## Value

A spliced list with `filter` in the format `attribute:operator:value`, suitable for passing straight into [`get_tracked_entities()`](./get-tracked-entities.md).

## Details

As documented for the DHIS2 Tracker API, the supported operators are:

- `eq` - `%.teq%` - Equality
- `ge` - `%.tge%` - Greater than or equal
- `gt` - `%.tgt%` - Greater than
- `le` - `%.tle%` - Less than or equal
- `lt` - `%.tlt%` - Less than
- `ne` - `%.tne%` - Inequality
- `like` - `%.tlike%` - Match anywhere
- `sw` - `%.tsw%` - Starts with
- `ew` - `%.tew%` - Ends with
- `in` - `%.tin%` - Match one or more values
- `null` - (no infix form; call `tracked_entity_filter(attr, 'null', NULL)`) - Attribute has no value
- `!null` - (no infix form; call `tracked_entity_filter(attr, '!null', NULL)`) - Attribute has a value

The infix operators are shorthand for the equivalent `tracked_entity_filter()` call, e.g. `mTYYajEhlPY %.teq% 'John'` is equivalent to `tracked_entity_filter('mTYYajEhlPY', 'eq', 'John')`. `null`/`!null` have no infix form since an infix operator needs a right-hand value.

This filter is only documented for the `trackedEntities` endpoint. DHIS2's published Tracker API docs do not describe an equivalent way to filter `events` or `enrollments`, so [`get_events()`](./get-events.md) and [`get_enrollments()`](./get-enrollments.md) reject a `filter` argument outright rather than silently sending it as unsupported query syntax.

[`metadata_filter()`](../dhis2-metadata/metadata-filter.md) and its infix operators (`%.eq%`, `%.in%`, etc.) are for a different DHIS2 API and are not interchangeable with this function — passing one to [`get_tracked_entities()`](./get-tracked-entities.md) raises an error, since several metadata operators (e.g. `ieq`, `token`, the anchored `like` variants) and the `in`/`!in` value-joining convention (comma-bracketed vs semicolon) don't match what the Tracker API expects.

## See also

Other tracker functions: [`get_enrollments`](./get-enrollments.md)`()`, [`get_events`](./get-events.md)`()`, [`get_relationships`](./get-relationships.md)`()`, [`get_tracked_entities`](./get-tracked-entities.md)`()`

## Examples

``` r
# Tracked entities where attribute mTYYajEhlPY equals "John"
tracked_entity_filter('mTYYajEhlPY', 'eq', 'John')
```

```output
<spliced>
$filter
[1] "mTYYajEhlPY:eq:John"
```

``` r
# Tracked entities where attribute mTYYajEhlPY is one of several values
tracked_entity_filter('mTYYajEhlPY', 'in', c('John', 'Jane'))
```

```output
<spliced>
$filter
[1] "mTYYajEhlPY:in:John;Jane"
```

``` r
# Equivalent, using the infix operator
mTYYajEhlPY %.teq% 'John'
```

```output
<spliced>
$filter
[1] "mTYYajEhlPY:eq:John"
```
