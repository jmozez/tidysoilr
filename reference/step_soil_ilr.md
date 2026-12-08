# Isometric log-ratio recipe step for soil texture

`step_soil_ilr()` creates a *specification* of a recipe step that
replaces sand, silt and clay with their two isometric log-ratio
coordinates
([`soil_texture_ilr()`](https://tidysoilr.in4metrix.dev/reference/soil_texture_ilr.md)),
so that models see unconstrained predictors instead of a closed
composition.

## Usage

``` r
step_soil_ilr(
  recipe,
  ...,
  role = "predictor",
  trained = FALSE,
  prefix = "ilr_",
  zero = 0.5,
  keep_original_cols = FALSE,
  columns = NULL,
  skip = FALSE,
  id = recipes::rand_id("soil_ilr")
)

# S3 method for class 'step_soil_ilr'
prep(x, training, info = NULL, ...)

# S3 method for class 'step_soil_ilr'
bake(object, new_data, ...)

# S3 method for class 'step_soil_ilr'
print(x, width = max(20, options()$width - 30), ...)

# S3 method for class 'step_soil_ilr'
tidy(x, ...)

# S3 method for class 'step_soil_ilr'
required_pkgs(x, ...)
```

## Arguments

- recipe:

  A recipe object.

- ...:

  Selector functions choosing exactly three columns, in the order sand,
  silt, clay.

- role:

  Role of the new columns.

- trained:

  A logical to indicate if the step has been trained.

- prefix:

  Prefix of the new column names (`<prefix>1`, `<prefix>2`).

- zero:

  Replacement value for zeros (percent).

- keep_original_cols:

  Keep the sand, silt and clay columns?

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
tibble with columns `terms`, `value` (the new column names) and `id`.

## References

Egozcue, J. J., Pawlowsky-Glahn, V., Mateu-Figueras, G. and
Barcelo-Vidal, C. (2003). Isometric logratio transformations for
compositional data analysis. *Mathematical Geology*, 35, 279-300.
[doi:10.1023/A:1023818214614](https://doi.org/10.1023/A%3A1023818214614)

## See also

Other recipes steps:
[`step_soil_savgol()`](https://tidysoilr.in4metrix.dev/reference/step_soil_savgol.md),
[`step_soil_snv()`](https://tidysoilr.in4metrix.dev/reference/step_soil_snv.md),
[`step_soil_texture()`](https://tidysoilr.in4metrix.dev/reference/step_soil_texture.md)

## Examples

``` r
library(recipes)
#> Loading required package: dplyr
#> 
#> Attaching package: ‘dplyr’
#> The following objects are masked from ‘package:stats’:
#> 
#>     filter, lag
#> The following objects are masked from ‘package:base’:
#> 
#>     intersect, setdiff, setequal, union
#> 
#> Attaching package: ‘recipes’
#> The following object is masked from ‘package:stats’:
#> 
#>     step
dat <- na.omit(png_profiles[c("oc", "sand", "silt", "clay")])
rec <- recipe(oc ~ sand + silt + clay, data = dat) |>
  step_soil_ilr(sand, silt, clay)
bake(prep(rec), new_data = NULL)
#> # A tibble: 139 × 3
#>       oc  ilr_1   ilr_2
#>    <dbl>  <dbl>   <dbl>
#>  1  34.7 -1.47  -0.0735
#>  2  14.2 -0.689 -0.689 
#>  3   7.9 -0.396 -0.913 
#>  4   5.5 -0.140 -1.14  
#>  5   2.7  0.594 -0.872 
#>  6  50   -1.01  -0.479 
#>  7   5.7 -2.56  -0.850 
#>  8   3.3 -3.70  -0.527 
#>  9   4.8 -2.73  -0.977 
#> 10   3.5 -3.27  -1.38  
#> # ℹ 129 more rows
```
