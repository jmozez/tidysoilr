# Savitzky-Golay recipe step

`step_soil_savgol()` creates a *specification* of a recipe step that
applies a Savitzky-Golay filter
([`soil_savgol()`](https://tidysoilr.in4metrix.dev/reference/soil_savgol.md))
across the selected spectral columns. The `(window - 1) / 2` columns at
each end of the spectrum are removed, because the filter cannot be
computed there; the remaining columns are replaced in place.

## Usage

``` r
step_soil_savgol(
  recipe,
  ...,
  role = NA,
  trained = FALSE,
  window = 11,
  poly = 2,
  deriv = 0,
  columns = NULL,
  removed = NULL,
  skip = FALSE,
  id = recipes::rand_id("soil_savgol")
)

# S3 method for class 'step_soil_savgol'
prep(x, training, info = NULL, ...)

# S3 method for class 'step_soil_savgol'
bake(object, new_data, ...)

# S3 method for class 'step_soil_savgol'
print(x, width = max(20, options()$width - 30), ...)

# S3 method for class 'step_soil_savgol'
tidy(x, ...)

# S3 method for class 'step_soil_savgol'
required_pkgs(x, ...)
```

## Arguments

- recipe:

  A recipe object.

- ...:

  One or more selector functions choosing the spectral columns.

- role:

  Not used by this step since no new variables are created.

- trained:

  A logical to indicate if the step has been trained.

- window:

  Window width in bands (odd).

- poly:

  Polynomial degree.

- deriv:

  Derivative order (0, 1 or 2).

- columns:

  A character vector of the selected columns, filled in by
  [`prep()`](https://recipes.tidymodels.org/reference/prep.html).

- removed:

  Edge columns removed, filled in by
  [`prep()`](https://recipes.tidymodels.org/reference/prep.html).

- skip:

  A logical. Should the step be skipped when the recipe is baked by
  [`bake()`](https://recipes.tidymodels.org/reference/bake.html)?

- id:

  A character string that is unique to this step.

- x:

  A step object.

- training:

  A data frame used to train the step.

- info:

  Variable information from the recipe.

- object:

  A trained step.

- new_data:

  A data frame to process.

- width:

  Print width.

## Value

An updated recipe with the new step added.
[`tidy()`](https://generics.r-lib.org/reference/tidy.html) returns a
tibble with columns `terms`, `window`, `poly`, `deriv` and `id`.

## References

Savitzky, A. and Golay, M. J. E. (1964). Smoothing and differentiation
of data by simplified least squares procedures. *Analytical Chemistry*,
36, 1627-1639.
[doi:10.1021/ac60214a047](https://doi.org/10.1021/ac60214a047)

## See also

Other recipes steps:
[`step_soil_ilr()`](https://tidysoilr.in4metrix.dev/reference/step_soil_ilr.md),
[`step_soil_snv()`](https://tidysoilr.in4metrix.dev/reference/step_soil_snv.md),
[`step_soil_texture()`](https://tidysoilr.in4metrix.dev/reference/step_soil_texture.md)

## Examples

``` r
library(recipes)
rec <- recipe(clay ~ ., data = soil_nir[c("clay", paste0("nm_", seq(400, 2480, 20)))]) |>
  step_soil_savgol(starts_with("nm_"), window = 7, deriv = 1)
prepped <- prep(rec)
ncol(bake(prepped, new_data = NULL))
#> [1] 100
tidy(prepped, number = 1)
#> # A tibble: 99 × 5
#>    terms  window  poly deriv id               
#>    <chr>   <dbl> <dbl> <dbl> <chr>            
#>  1 nm_460      7     2     1 soil_savgol_1Tjgi
#>  2 nm_480      7     2     1 soil_savgol_1Tjgi
#>  3 nm_500      7     2     1 soil_savgol_1Tjgi
#>  4 nm_520      7     2     1 soil_savgol_1Tjgi
#>  5 nm_540      7     2     1 soil_savgol_1Tjgi
#>  6 nm_560      7     2     1 soil_savgol_1Tjgi
#>  7 nm_580      7     2     1 soil_savgol_1Tjgi
#>  8 nm_600      7     2     1 soil_savgol_1Tjgi
#>  9 nm_620      7     2     1 soil_savgol_1Tjgi
#> 10 nm_640      7     2     1 soil_savgol_1Tjgi
#> # ℹ 89 more rows
```
