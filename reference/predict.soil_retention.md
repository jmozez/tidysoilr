# Predict water content from fitted retention curves

Predict water content from fitted retention curves

## Usage

``` r
# S3 method for class 'soil_retention'
predict(object, new_data = NULL, h = 10^seq(0, 4.2, by = 0.1), ...)
```

## Arguments

- object:

  A `<soil_retention>` from
  [`soil_vg_fit()`](https://tidysoilr.in4metrix.dev/reference/soil_vg_fit.md).

- new_data:

  Optional data frame with the group columns and a suction column named
  as in the fit. If `NULL`, every curve is evaluated at `h`.

- h:

  Suctions used when `new_data` is `NULL`.

- ...:

  Not used.

## Value

A tibble with the group columns, the suction and `.pred`.

## See also

Other water retention:
[`soil_awc()`](https://tidysoilr.in4metrix.dev/reference/soil_awc.md),
[`soil_infiltration_fit()`](https://tidysoilr.in4metrix.dev/reference/soil_infiltration_fit.md),
[`soil_vg_conductivity()`](https://tidysoilr.in4metrix.dev/reference/soil_vg_conductivity.md),
[`soil_vg_fit()`](https://tidysoilr.in4metrix.dev/reference/soil_vg_fit.md),
[`soil_vg_theta()`](https://tidysoilr.in4metrix.dev/reference/soil_vg_theta.md)

## Examples

``` r
fits <- soil_vg_fit(soil_retention_lab, h_cm, theta, .by = sample)
predict(fits, h = c(10, 330, 15000))
#> # A tibble: 36 × 3
#>    sample  h_cm  .pred
#>    <chr>  <dbl>  <dbl>
#>  1 S01       10 0.207 
#>  2 S01      330 0.0327
#>  3 S01    15000 0.0300
#>  4 S02       10 0.211 
#>  5 S02      330 0.0322
#>  6 S02    15000 0.0300
#>  7 S03       10 0.266 
#>  8 S03      330 0.0602
#>  9 S03    15000 0.0580
#> 10 S04       10 0.267 
#> # ℹ 26 more rows
```
