# Texture class accuracy allowing adjacent classes

The proportion of samples whose predicted texture class is either the
true class or a class that shares a boundary with it on the texture
triangle. Texture classes are arbitrary divisions of a continuum, so a
prediction of "clay loam" for a "silty clay loam" sample is a smaller
error than a prediction of "sand"; this metric complements plain
[`yardstick::accuracy()`](https://yardstick.tidymodels.org/reference/accuracy.html)
for classified texture predictions.

## Usage

``` r
texture_adjacent_accuracy(data, ...)

# S3 method for class 'data.frame'
texture_adjacent_accuracy(
  data,
  truth,
  estimate,
  system = "usda",
  estimator = NULL,
  na_rm = TRUE,
  case_weights = NULL,
  event_level = NULL,
  ...
)

texture_adjacent_accuracy_vec(
  truth,
  estimate,
  system = "usda",
  estimator = NULL,
  na_rm = TRUE,
  case_weights = NULL,
  ...
)
```

## Arguments

- data:

  A data frame with the `truth` and `estimate` columns.

- ...:

  Not used.

- truth, estimate:

  Columns of true and predicted texture classes (factors with the same
  levels, for example from
  [`soil_texture_class()`](https://tidysoilr.in4metrix.dev/reference/soil_texture_class.md)).

- system:

  `"usda"` or `"fao"`: which triangle defines adjacency.

- estimator:

  Not used; always `"multiclass"`.

- na_rm:

  Remove missing values?

- case_weights:

  Optional column of case weights.

- event_level:

  Not used.

## Value

For `texture_adjacent_accuracy()`, a tibble with `.metric`, `.estimator`
and `.estimate`. For `texture_adjacent_accuracy_vec()`, a single number
between 0 and 1.

## See also

Other soil metrics:
[`sep()`](https://tidysoilr.in4metrix.dev/reference/sep.md)

## Examples

``` r
lv <- soil_texture_polygons("usda")$class |> levels()
df <- data.frame(
  truth = factor(c("clay", "silty clay loam", "loam", "sand"), levels = lv),
  pred = factor(c("clay", "clay loam", "sandy loam", "silt"), levels = lv)
)
texture_adjacent_accuracy(df, truth, pred)
#> # A tibble: 1 × 3
#>   .metric                   .estimator .estimate
#>   <chr>                     <chr>          <dbl>
#> 1 texture_adjacent_accuracy multiclass      0.75
yardstick::accuracy(df, truth, pred)
#> # A tibble: 1 × 3
#>   .metric  .estimator .estimate
#>   <chr>    <chr>          <dbl>
#> 1 accuracy multiclass      0.25
```
