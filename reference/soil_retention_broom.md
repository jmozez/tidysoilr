# Tidy, glance at and augment water retention fits

- [`tidy()`](https://generics.r-lib.org/reference/tidy.html) returns one
  row per curve and parameter.

- [`glance()`](https://generics.r-lib.org/reference/glance.html) returns
  a one-row summary of all curves.

- [`augment()`](https://generics.r-lib.org/reference/augment.html)
  returns the measured points with fitted values and residuals.

## Usage

``` r
# S3 method for class 'soil_retention'
tidy(x, ...)

# S3 method for class 'soil_retention'
glance(x, ...)

# S3 method for class 'soil_retention'
augment(x, ...)
```

## Arguments

- x:

  A `<soil_retention>` from
  [`soil_vg_fit()`](https://tidysoilr.in4metrix.dev/reference/soil_vg_fit.md).

- ...:

  Not used.

## Value

A tibble.

## See also

Other broom methods:
[`glance.soil_profile()`](https://tidysoilr.in4metrix.dev/reference/glance.soil_profile.md),
[`soil_pls_broom`](https://tidysoilr.in4metrix.dev/reference/soil_pls_broom.md),
[`tidy.soil_spectra()`](https://tidysoilr.in4metrix.dev/reference/tidy.soil_spectra.md)

## Examples

``` r
fits <- soil_vg_fit(soil_retention_lab, h_cm, theta, .by = sample)
tidy(fits)
#> # A tibble: 48 × 3
#>    sample term    estimate
#>    <chr>  <chr>      <dbl>
#>  1 S01    theta_r    0.03 
#>  2 S01    theta_s    0.433
#>  3 S01    alpha      0.174
#>  4 S01    n          2.23 
#>  5 S02    theta_r    0.03 
#>  6 S02    theta_s    0.427
#>  7 S02    alpha      0.162
#>  8 S02    n          2.30 
#>  9 S03    theta_r    0.058
#> 10 S03    theta_s    0.405
#> # ℹ 38 more rows
glance(fits)
#> # A tibble: 1 × 5
#>   n_curves n_converged n_obs mean_rmse median_r_squared
#>      <int>       <int> <int>     <dbl>            <dbl>
#> 1       12          12   108   0.00565            0.998
augment(fits)
#> # A tibble: 108 × 5
#>    sample  h_cm theta .fitted     .resid
#>    <chr>  <dbl> <dbl>   <dbl>      <dbl>
#>  1 S01        0 0.433  0.433  -0.0000626
#>  2 S01       10 0.208  0.207   0.000745 
#>  3 S01       30 0.078  0.0819 -0.00394  
#>  4 S01       60 0.055  0.0523  0.00267  
#>  5 S01      100 0.045  0.0419  0.00309  
#>  6 S01      330 0.03   0.0327 -0.00273  
#>  7 S01     1000 0.041  0.0307  0.0103   
#>  8 S01     3000 0.039  0.0302  0.00882  
#>  9 S01    15000 0.046  0.0300  0.0160   
#> 10 S02        0 0.427  0.427  -0.000133 
#> # ℹ 98 more rows
```
