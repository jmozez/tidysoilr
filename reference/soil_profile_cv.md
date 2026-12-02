# Profile-grouped cross-validation

Splits layers into `v` folds so that all layers of a profile fall in the
same fold. Layers of one profile are strongly correlated, so ordinary
random folds leak information between analysis and assessment sets and
overstate the accuracy of soil property models. Profiles are assigned to
folds so that folds hold similar numbers of layers.

## Usage

``` r
soil_profile_cv(.data, id = NULL, v = 5)
```

## Arguments

- .data:

  A
  [`soil_profile()`](https://tidysoilr.in4metrix.dev/reference/soil_profile.md)
  or data frame.

- id:

  \<[`tidy-select`](https://tidyselect.r-lib.org/reference/language.html)\>
  Profile identifier. Taken from a `<soil_profile>` when not given.

- v:

  Number of folds.

## Value

An `rset` of class `soil_profile_cv` with columns `splits` and `id`,
usable with `tune::fit_resamples()`.

## See also

Other resampling:
[`soil_kennard_stone()`](https://tidysoilr.in4metrix.dev/reference/soil_kennard_stone.md),
[`soil_spatial_block_cv()`](https://tidysoilr.in4metrix.dev/reference/soil_spatial_block_cv.md)

## Examples

``` r
set.seed(1)
prof <- soil_profile(png_profiles, profile, top, bottom)
folds <- soil_profile_cv(prof, v = 5)
folds
#> #  Profile-grouped cross-validation: 5 folds by profile
#> # A tibble: 5 × 2
#>   splits           id   
#>   <list>           <chr>
#> 1 <split [120/30]> Fold1
#> 2 <split [120/30]> Fold2
#> 3 <split [120/30]> Fold3
#> 4 <split [120/30]> Fold4
#> 5 <split [120/30]> Fold5
# No profile appears in both sets
a <- rsample::analysis(folds$splits[[1]])
b <- rsample::assessment(folds$splits[[1]])
intersect(a$profile, b$profile)
#> character(0)
```
