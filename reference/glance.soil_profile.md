# Glance at a soil profile table

Glance at a soil profile table

## Usage

``` r
# S3 method for class 'soil_profile'
glance(x, ...)
```

## Arguments

- x:

  A
  [`soil_profile()`](https://tidysoilr.in4metrix.dev/reference/soil_profile.md).

- ...:

  Not used.

## Value

A one-row tibble with the number of profiles and layers, the median and
maximum profile depth and the number of depth problems found by
[`soil_profile_check()`](https://tidysoilr.in4metrix.dev/reference/soil_profile_check.md).

## See also

Other broom methods:
[`soil_pls_broom`](https://tidysoilr.in4metrix.dev/reference/soil_pls_broom.md),
[`soil_retention_broom`](https://tidysoilr.in4metrix.dev/reference/soil_retention_broom.md),
[`tidy.soil_spectra()`](https://tidysoilr.in4metrix.dev/reference/tidy.soil_spectra.md)

## Examples

``` r
glance(soil_profile(png_profiles, profile, top, bottom))
#> # A tibble: 1 × 5
#>   n_profiles n_layers median_depth max_depth n_issues
#>        <int>    <int>        <dbl>     <dbl>    <int>
#> 1         32      150         142.       402        2
```
