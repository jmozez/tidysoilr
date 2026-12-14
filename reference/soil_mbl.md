# Memory-based learning for soil spectra

Predicts a soil property for each new spectrum from a local model fitted
to its most similar spectra in a spectral library: the memory-based
learning (MBL) approach of Ramirez-Lopez et al. (2013), a standard way
to predict from large and diverse soil spectral libraries such as the
global library of Shepherd et al. (2022).

## Usage

``` r
soil_mbl(library_x, library_y, new_x, k = 100, num_comp = 10, pca_comp = 10)
```

## Arguments

- library_x:

  A matrix or data frame of library spectra (one row per sample, one
  numeric column per wavelength).

- library_y:

  Numeric response for the library samples.

- new_x:

  Spectra to predict, with the same columns as `library_x`.

- k:

  Number of nearest neighbours in each local model.

- num_comp:

  Number of PLS components in each local model.

- pca_comp:

  Number of principal components for the dissimilarity.

## Value

A tibble with one row per new spectrum: `.pred`, the mean dissimilarity
of its neighbours (`dissimilarity`, larger means the spectrum is unlike
the library and the prediction is less certain) and the range of the
neighbours' responses (`y_min`, `y_max`).

## Details

Similarity is the Mahalanobis distance between principal component
scores of the library and the new spectra together, as in the
**resemble** package; each prediction is a partial least squares model
fitted to the `k` nearest library samples. A small local model follows
the local relationship between spectrum and property, which is why MBL
usually beats a global model on large libraries.

Predictions match
[`resemble::mbl()`](https://l-ramirez-lopez.github.io/resemble/reference/mbl.html)
with the same neighbourhood, dissimilarity and number of PLS components
in the test suite.

## References

Ramirez-Lopez, L., Behrens, T., Schmidt, K., Stevens, A., Dematte, J. A.
M. and Scholten, T. (2013). The spectrum-based learner: a new local
approach for modeling soil vis-NIR spectra of complex datasets.
*Geoderma*, 195-196, 268-279.
[doi:10.1016/j.geoderma.2012.12.014](https://doi.org/10.1016/j.geoderma.2012.12.014)

Shepherd, K. D., Ferguson, R., Hoover, D., van Egmond, F., Sanderman, J.
and Ge, Y. (2022). A global soil spectral calibration library and
estimation service. *Soil Security*, 7, 100061.
[doi:10.1016/j.soisec.2022.100061](https://doi.org/10.1016/j.soisec.2022.100061)

## See also

Other parsnip models:
[`predict.soil_pls_fit()`](https://tidysoilr.in4metrix.dev/reference/predict.soil_pls_fit.md),
[`soil_pls()`](https://tidysoilr.in4metrix.dev/reference/soil_pls.md),
[`soil_pls_fit()`](https://tidysoilr.in4metrix.dev/reference/soil_pls_fit.md)

## Examples

``` r
nir <- as.matrix(soil_nir[grep("^nm_", names(soil_nir))])
lib <- 1:90
pred <- soil_mbl(nir[lib, ], soil_nir$clay[lib], nir[-lib, ], k = 40,
  num_comp = 6)
head(pred)
#> # A tibble: 6 × 4
#>   .pred dissimilarity y_min y_max
#>   <dbl>         <dbl> <dbl> <dbl>
#> 1  34.2         1.62    3    55.8
#> 2  44.4         1.07   19.8  61.7
#> 3  51.1         0.960  16.8  61.7
#> 4  24.1         1.22    3    59.9
#> 5  60.7         1.08   20.5  61.7
#> 6  23.8         1.28    3    59.2
sqrt(mean((pred$.pred - soil_nir$clay[-lib])^2))
#> [1] 0.7004762
```
