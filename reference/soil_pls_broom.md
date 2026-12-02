# Tidy, glance at and augment PLS fits

- [`tidy()`](https://generics.r-lib.org/reference/tidy.html) returns the
  regression coefficients (`type = "coefficients"`) or the variable
  importance in projection scores (`type = "vip"`; values above 1 are
  conventionally important).

- [`glance()`](https://generics.r-lib.org/reference/glance.html) returns
  a one-row summary.

- [`augment()`](https://generics.r-lib.org/reference/augment.html) adds
  predictions to `new_data`.

## Usage

``` r
# S3 method for class 'soil_pls_fit'
tidy(x, type = c("coefficients", "vip"), num_comp = NULL, ...)

# S3 method for class 'soil_pls_fit'
glance(x, ...)

# S3 method for class 'soil_pls_fit'
augment(x, new_data, num_comp = NULL, ...)
```

## Arguments

- x:

  A `soil_pls_fit` (or a parsnip fit of
  [`soil_pls()`](https://tidysoilr.in4metrix.dev/reference/soil_pls.md);
  use
  [`parsnip::extract_fit_engine()`](https://hardhat.tidymodels.org/reference/hardhat-extract.html)).

- type:

  `"coefficients"` or `"vip"`.

- num_comp:

  Number of components for the coefficients.

- ...:

  Not used.

- new_data:

  A data frame with the predictors.

## Value

A tibble.

## See also

Other broom methods:
[`glance.soil_profile()`](https://tidysoilr.in4metrix.dev/reference/glance.soil_profile.md),
[`soil_retention_broom`](https://tidysoilr.in4metrix.dev/reference/soil_retention_broom.md),
[`tidy.soil_spectra()`](https://tidysoilr.in4metrix.dev/reference/tidy.soil_spectra.md)

## Examples

``` r
nir <- soil_nir[grep("^nm_", names(soil_nir))]
fit <- soil_pls_fit(nir, soil_nir$clay, num_comp = 5)
tidy(fit)
#> # A tibble: 106 × 2
#>    term        estimate
#>    <chr>          <dbl>
#>  1 (Intercept)    35.4 
#>  2 nm_400        -21.0 
#>  3 nm_420        -39.3 
#>  4 nm_440        -31.9 
#>  5 nm_460        -14.4 
#>  6 nm_480        -11.3 
#>  7 nm_500          1.72
#>  8 nm_520         21.1 
#>  9 nm_540         14.1 
#> 10 nm_560         38.9 
#> # ℹ 96 more rows
tidy(fit, type = "vip")
#> # A tibble: 105 × 2
#>    term     vip
#>    <chr>  <dbl>
#>  1 nm_400 0.355
#>  2 nm_420 0.388
#>  3 nm_440 0.400
#>  4 nm_460 0.398
#>  5 nm_480 0.420
#>  6 nm_500 0.435
#>  7 nm_520 0.453
#>  8 nm_540 0.461
#>  9 nm_560 0.481
#> 10 nm_580 0.491
#> # ℹ 95 more rows
glance(fit)
#> # A tibble: 1 × 5
#>   num_comp     n n_predictors r_squared  rmse
#>      <dbl> <int>        <int>     <dbl> <dbl>
#> 1        5   120          105     0.997 0.816
augment(fit, soil_nir)[c("clay", ".pred")]
#> # A tibble: 120 × 2
#>     clay .pred
#>    <dbl> <dbl>
#>  1  29.9  30.2
#>  2  26.7  26.5
#>  3  38.9  39.4
#>  4  44.2  44.1
#>  5  25.2  26.1
#>  6  32.9  33.1
#>  7  33.1  33.0
#>  8  20.5  20.0
#>  9  35.3  34.9
#> 10  60.4  62.2
#> # ℹ 110 more rows
```
