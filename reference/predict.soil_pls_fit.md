# Predict from a fitted PLS model

Predict from a fitted PLS model

## Usage

``` r
# S3 method for class 'soil_pls_fit'
predict(object, new_data, num_comp = NULL, ...)
```

## Arguments

- object:

  A `soil_pls_fit` object.

- new_data:

  A data frame or matrix with the predictor columns.

- num_comp:

  Number of components to use (at most the number fitted).

- ...:

  Not used.

## Value

A numeric vector of predictions.

## See also

Other parsnip models:
[`soil_mbl()`](https://tidysoilr.in4metrix.dev/reference/soil_mbl.md),
[`soil_pls()`](https://tidysoilr.in4metrix.dev/reference/soil_pls.md),
[`soil_pls_fit()`](https://tidysoilr.in4metrix.dev/reference/soil_pls_fit.md)

## Examples

``` r
nir <- soil_nir[grep("^nm_", names(soil_nir))]
fit <- soil_pls_fit(nir, soil_nir$clay, num_comp = 6)
head(predict(fit, nir, num_comp = 3))
#> [1] 30.33455 26.01737 38.96221 44.54455 26.30696 33.44240
```
