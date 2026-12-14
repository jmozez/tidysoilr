# Standard normal variate recipe step

`step_soil_snv()` creates a *specification* of a recipe step that
applies the standard normal variate transform
([`soil_snv()`](https://tidysoilr.in4metrix.dev/reference/soil_snv.md))
row by row across the selected spectral columns, replacing them in
place. Select the columns in order of wavelength.

## Usage

``` r
step_soil_snv(
  recipe,
  ...,
  role = NA,
  trained = FALSE,
  columns = NULL,
  skip = FALSE,
  id = recipes::rand_id("soil_snv")
)

# S3 method for class 'step_soil_snv'
prep(x, training, info = NULL, ...)

# S3 method for class 'step_soil_snv'
bake(object, new_data, ...)

# S3 method for class 'step_soil_snv'
print(x, width = max(20, options()$width - 30), ...)

# S3 method for class 'step_soil_snv'
tidy(x, ...)

# S3 method for class 'step_soil_snv'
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

- columns:

  A character vector of the selected columns, filled in by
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
tibble with columns `terms` and `id`.

## References

Barnes, R. J., Dhanoa, M. S. and Lister, S. J. (1989). Standard normal
variate transformation and de-trending of near-infrared diffuse
reflectance spectra. *Applied Spectroscopy*, 43, 772-777.
[doi:10.1366/0003702894202201](https://doi.org/10.1366/0003702894202201)

## See also

Other recipes steps:
[`step_soil_ilr()`](https://tidysoilr.in4metrix.dev/reference/step_soil_ilr.md),
[`step_soil_savgol()`](https://tidysoilr.in4metrix.dev/reference/step_soil_savgol.md),
[`step_soil_texture()`](https://tidysoilr.in4metrix.dev/reference/step_soil_texture.md)

## Examples

``` r
library(recipes)
rec <- recipe(clay ~ ., data = soil_nir[c("clay", paste0("nm_", seq(400, 2480, 20)))]) |>
  step_soil_snv(starts_with("nm_"))
prepped <- prep(rec)
bake(prepped, new_data = NULL)[1:3, 1:5]
#> # A tibble: 3 × 5
#>   nm_400 nm_420 nm_440 nm_460 nm_480
#>    <dbl>  <dbl>  <dbl>  <dbl>  <dbl>
#> 1  -2.25  -2.20  -2.13  -2.08  -1.97
#> 2  -2.01  -1.98  -1.95  -1.92  -1.90
#> 3  -2.16  -2.10  -2.04  -2.00  -1.93
tidy(prepped, number = 1)
#> # A tibble: 105 × 2
#>    terms  id            
#>    <chr>  <chr>         
#>  1 nm_400 soil_snv_ouKOy
#>  2 nm_420 soil_snv_ouKOy
#>  3 nm_440 soil_snv_ouKOy
#>  4 nm_460 soil_snv_ouKOy
#>  5 nm_480 soil_snv_ouKOy
#>  6 nm_500 soil_snv_ouKOy
#>  7 nm_520 soil_snv_ouKOy
#>  8 nm_540 soil_snv_ouKOy
#>  9 nm_560 soil_snv_ouKOy
#> 10 nm_580 soil_snv_ouKOy
#> # ℹ 95 more rows
```
