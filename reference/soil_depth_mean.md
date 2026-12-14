# Depth-weighted mean of soil properties

Computes the thickness-weighted mean of one or more properties over a
depth interval (for example 0 to 30 cm) for every profile, prorating
layers that cross the interval limits. Missing values are skipped, and
`coverage` reports the share of the interval that contributed.

## Usage

``` r
soil_depth_mean(
  .data,
  ...,
  from = 0,
  to = 30,
  id = NULL,
  top = NULL,
  bottom = NULL
)
```

## Arguments

- .data:

  A
  [`soil_profile()`](https://tidysoilr.in4metrix.dev/reference/soil_profile.md)
  or a data frame of layers.

- ...:

  \<[`tidy-select`](https://tidyselect.r-lib.org/reference/language.html)\>
  Numeric property columns.

- from, to:

  Upper and lower limits of the interval.

- id, top, bottom:

  \<[`tidy-select`](https://tidyselect.r-lib.org/reference/language.html)\>
  Profile identifier and depth columns. Taken from a `<soil_profile>`
  when not given.

## Value

A tibble with one row per profile: the identifier, `from`, `to`, the
weighted mean of each property and `coverage` (0 to 1, for the first
property).

## See also

Other soil profiles:
[`soil_profile_check()`](https://tidysoilr.in4metrix.dev/reference/soil_profile_check.md),
[`soil_slice()`](https://tidysoilr.in4metrix.dev/reference/soil_slice.md)

## Examples

``` r
prof <- soil_profile(png_profiles, profile, top, bottom)
soil_depth_mean(prof, clay, oc, ph_water, from = 0, to = 30)
#> # A tibble: 32 × 7
#>    profile  from    to  clay    oc ph_water coverage
#>    <chr>   <dbl> <dbl> <dbl> <dbl>    <dbl>    <dbl>
#>  1 82P0793     0    30  48.6  34.7     6.2       1  
#>  2 82P0794     0    30  64.0  35.2     5.2       1  
#>  3 82P0795     0    30  40.6  59       5.6       1  
#>  4 82P0796     0    30  47.6  32.5     5.06      1  
#>  5 82P0798     0    30  10.7 106.      5.3       1  
#>  6 82P0800     0    30  48.1  62.4     4.78      1  
#>  7 82P0802     0    30  11.3  98.0     4.8       1  
#>  8 83P0860     0    30  47.1  41       5.24      1  
#>  9 PG0001      0    30  36    14       6.4       0.5
#> 10 PG0002      0    30  16    37       7.7       1  
#> # ℹ 22 more rows
```
