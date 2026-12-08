# Fit engine for `soil_pls()`

The fitting function called by parsnip for
[`soil_pls()`](https://tidysoilr.in4metrix.dev/reference/soil_pls.md).
It is exported so that parsnip can call it and for use without
tidymodels; most users should use
[`soil_pls()`](https://tidysoilr.in4metrix.dev/reference/soil_pls.md).

## Usage

``` r
soil_pls_fit(x, y, num_comp = 10, scale = FALSE)
```

## Arguments

- x:

  A data frame or matrix of numeric predictors.

- y:

  A numeric response.

- num_comp:

  Number of latent components (reduced to the number the data support).

- scale:

  Scale predictors to unit variance?

## Value

An object of class `soil_pls_fit`.

## See also

Other parsnip models:
[`predict.soil_pls_fit()`](https://tidysoilr.in4metrix.dev/reference/predict.soil_pls_fit.md),
[`soil_mbl()`](https://tidysoilr.in4metrix.dev/reference/soil_mbl.md),
[`soil_pls()`](https://tidysoilr.in4metrix.dev/reference/soil_pls.md)

## Examples

``` r
nir <- soil_nir[grep("^nm_", names(soil_nir))]
fit <- soil_pls_fit(nir, soil_nir$clay, num_comp = 4)
fit
#> <soil_pls_fit> PLS regression with 4 components on 105 predictors
#> Calibration R squared 0.995, RMSE 1 (n = 120)
head(predict(fit, nir))
#> [1] 30.34914 25.77244 38.86403 44.30125 26.48978 33.24496
```
