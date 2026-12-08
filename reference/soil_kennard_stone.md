# Kennard-Stone calibration and validation split

Selects a calibration (analysis) set that spans the predictor space with
the Kennard and Stone (1969) algorithm, widely used to build soil
spectral libraries: the two most distant samples are taken first, then
repeatedly the sample farthest from those already selected. Distances
are Euclidean on the principal component scores of the standardised
predictors, which equals the Mahalanobis distance when all components
are kept.

## Usage

``` r
soil_kennard_stone(.data, ..., prop = 0.75, n_comp = NULL)
```

## Arguments

- .data:

  A data frame or
  [`soil_spectra()`](https://tidysoilr.in4metrix.dev/reference/soil_spectra.md)
  table.

- ...:

  \<[`tidy-select`](https://tidyselect.r-lib.org/reference/language.html)\>
  Predictor columns. Defaults to the spectral columns of a
  `<soil_spectra>`.

- prop:

  Proportion of samples in the calibration set.

- n_comp:

  Number of principal components used for distances (`NULL` for enough
  to explain 99 percent of the variance).

## Value

An `rsplit` (class `soil_kennard_stone_split`); use
[`rsample::training()`](https://rsample.tidymodels.org/reference/initial_split.html)
and
[`rsample::testing()`](https://rsample.tidymodels.org/reference/initial_split.html)
on it.

## References

Kennard, R. W. and Stone, L. A. (1969). Computer aided design of
experiments. *Technometrics*, 11, 137-148.
[doi:10.1080/00401706.1969.10490666](https://doi.org/10.1080/00401706.1969.10490666)

## See also

Other resampling:
[`soil_profile_cv()`](https://tidysoilr.in4metrix.dev/reference/soil_profile_cv.md),
[`soil_spatial_block_cv()`](https://tidysoilr.in4metrix.dev/reference/soil_spatial_block_cv.md)

## Examples

``` r
spec <- soil_spectra(soil_nir, dplyr::starts_with("nm_"))
split <- soil_kennard_stone(spec, prop = 0.7)
split
#> <Analysis/Assess/Total>
#> <84/36/120>
nrow(rsample::training(split))
#> [1] 84
```
