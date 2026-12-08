# Partial least squares regression for soil spectroscopy

`soil_pls()` defines a partial least squares (PLS) regression model for
the tidymodels framework, the standard calibration model in soil
spectroscopy. The `"nipals"` engine fits a single-response PLS model
with the NIPALS algorithm (Wold et al. 2001) in base R, so unlike
[`parsnip::pls()`](https://parsnip.tidymodels.org/reference/pls.html) it
needs no Bioconductor packages. Predictors are centred, and scaled when
the engine argument `scale = TRUE`. Tune `num_comp` with resampling, for
example
[`soil_profile_cv()`](https://tidysoilr.in4metrix.dev/reference/soil_profile_cv.md)
or
[`soil_kennard_stone()`](https://tidysoilr.in4metrix.dev/reference/soil_kennard_stone.md).

## Usage

``` r
soil_pls(mode = "regression", engine = "nipals", num_comp = NULL)
```

## Arguments

- mode:

  Must be `"regression"`.

- engine:

  `"nipals"`.

- num_comp:

  Number of latent components.

## Value

A model specification of class `soil_pls`.

## References

Wold, S., Sjostrom, M. and Eriksson, L. (2001). PLS-regression: a basic
tool of chemometrics. *Chemometrics and Intelligent Laboratory Systems*,
58, 109-130.
[doi:10.1016/S0169-7439(01)00155-1](https://doi.org/10.1016/S0169-7439%2801%2900155-1)

## See also

Other parsnip models:
[`predict.soil_pls_fit()`](https://tidysoilr.in4metrix.dev/reference/predict.soil_pls_fit.md),
[`soil_mbl()`](https://tidysoilr.in4metrix.dev/reference/soil_mbl.md),
[`soil_pls_fit()`](https://tidysoilr.in4metrix.dev/reference/soil_pls_fit.md)

## Examples

``` r
nir <- soil_nir[c("clay", grep("^nm_", names(soil_nir), value = TRUE))]
spec <- soil_pls(num_comp = 5) |> parsnip::set_engine("nipals")
fit <- parsnip::fit(spec, clay ~ ., data = nir)
predict(fit, nir[1:5, ])
#> # A tibble: 5 × 1
#>   .pred
#>   <dbl>
#> 1  30.4
#> 2  26.9
#> 3  39.6
#> 4  43.6
#> 5  26.1
```
