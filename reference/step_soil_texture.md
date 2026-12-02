# Texture class recipe step

`step_soil_texture()` creates a *specification* of a recipe step that
adds a factor of USDA or FAO texture classes
([`soil_texture_class()`](https://tidysoilr.in4metrix.dev/reference/soil_texture_class.md))
computed from sand, silt and clay. The factor always has every class as
a level, so dummy variables are consistent between data sets.

## Usage

``` r
step_soil_texture(
  recipe,
  ...,
  role = "predictor",
  trained = FALSE,
  system = c("usda", "fao"),
  name = "texture_class",
  keep_original_cols = TRUE,
  columns = NULL,
  skip = FALSE,
  id = recipes::rand_id("soil_texture")
)

# S3 method for class 'step_soil_texture'
prep(x, training, info = NULL, ...)

# S3 method for class 'step_soil_texture'
bake(object, new_data, ...)

# S3 method for class 'step_soil_texture'
print(x, width = max(20, options()$width - 30), ...)

# S3 method for class 'step_soil_texture'
tidy(x, ...)

# S3 method for class 'step_soil_texture'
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

- system:

  `"usda"` or `"fao"`.

- name:

  Name of the new column.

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
tibble with columns `terms`, `system` and `id`.

## References

Soil Science Division Staff (2017). *Soil Survey Manual*. USDA Handbook
18. Government Printing Office, Washington, DC.

FAO (2006). *Guidelines for Soil Description*, 4th edition. FAO, Rome.

FAO/IIASA/ISRIC/ISSCAS/JRC (2012). *Harmonized World Soil Database*
(version 1.2). FAO, Rome and IIASA, Laxenburg.

## See also

Other recipes steps:
[`step_soil_ilr()`](https://tidysoilr.in4metrix.dev/reference/step_soil_ilr.md),
[`step_soil_savgol()`](https://tidysoilr.in4metrix.dev/reference/step_soil_savgol.md),
[`step_soil_snv()`](https://tidysoilr.in4metrix.dev/reference/step_soil_snv.md)

## Examples

``` r
library(recipes)
dat <- na.omit(png_profiles[c("oc", "sand", "silt", "clay")])
rec <- recipe(oc ~ sand + silt + clay, data = dat) |>
  step_soil_texture(sand, silt, clay)
table(bake(prep(rec), new_data = NULL)$texture_class)
#> 
#>            sand      loamy sand      sandy loam            loam       silt loam 
#>               4               0               3               9               8 
#>            silt sandy clay loam       clay loam silty clay loam      sandy clay 
#>               2               5               9               7               2 
#>      silty clay            clay 
#>               4              86 
```
