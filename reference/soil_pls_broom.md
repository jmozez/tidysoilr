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
#>  1 (Intercept)     35.4
#>  2 nm_400          15.3
#>  3 nm_420         -15.9
#>  4 nm_440         -11.0
#>  5 nm_460          12.1
#>  6 nm_480          10.1
#>  7 nm_500          31.6
#>  8 nm_520          48.7
#>  9 nm_540          21.4
#> 10 nm_560          51.9
#> # ℹ 96 more rows
tidy(fit, type = "vip")
#> # A tibble: 105 × 2
#>    term     vip
#>    <chr>  <dbl>
#>  1 nm_400 0.328
#>  2 nm_420 0.352
#>  3 nm_440 0.373
#>  4 nm_460 0.386
#>  5 nm_480 0.415
#>  6 nm_500 0.436
#>  7 nm_520 0.462
#>  8 nm_540 0.476
#>  9 nm_560 0.495
#> 10 nm_580 0.512
#> # ℹ 95 more rows
glance(fit)
#> # A tibble: 1 × 5
#>   num_comp     n n_predictors r_squared  rmse
#>      <dbl> <int>        <int>     <dbl> <dbl>
#> 1        5   120          105     0.998 0.693
augment(fit, soil_nir)[c("clay", ".pred")]
#> # A tibble: 120 × 2
#>     clay .pred
#>    <dbl> <dbl>
#>  1  29.9  30.4
#>  2  26.7  26.9
#>  3  38.9  39.6
#>  4  44.2  43.6
#>  5  25.2  26.1
#>  6  32.9  33.1
#>  7  33.1  32.5
#>  8  20.5  20.3
#>  9  35.3  35.0
#> 10  60.4  61.5
#> # ℹ 110 more rows
```
