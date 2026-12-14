# Soil reaction class from pH

Classifies pH (in water) into the soil reaction classes of the USDA Soil
Survey Manual, from "ultra acid" (\< 3.5) to "very strongly alkaline"
(\> 9.0).

## Usage

``` r
soil_ph_class(.data, ph, .name = "ph_class")
```

## Arguments

- .data:

  A data frame.

- ph:

  \<[`tidy-select`](https://tidyselect.r-lib.org/reference/language.html)\>
  pH measured in water.

- .name:

  Name of the new column.

## Value

`.data` with an ordered factor of reaction classes.

## References

Soil Science Division Staff (2017). *Soil Survey Manual*. USDA Handbook
18. Government Printing Office, Washington, DC.

## See also

Other soil fertility:
[`soil_base_saturation()`](https://tidysoilr.in4metrix.dev/reference/soil_base_saturation.md),
[`soil_fertility_rating()`](https://tidysoilr.in4metrix.dev/reference/soil_fertility_rating.md),
[`soil_fertility_thresholds()`](https://tidysoilr.in4metrix.dev/reference/soil_fertility_thresholds.md),
[`soil_nutrient_index()`](https://tidysoilr.in4metrix.dev/reference/soil_nutrient_index.md)

## Examples

``` r
png_profiles |>
  soil_ph_class(ph_water) |>
  dplyr::count(ph_class)
#> # A tibble: 9 × 2
#>   ph_class                n
#>   <ord>               <int>
#> 1 extremely acid          7
#> 2 very strongly acid     20
#> 3 strongly acid          31
#> 4 moderately acid        43
#> 5 slightly acid          23
#> 6 neutral                14
#> 7 slightly alkaline       7
#> 8 moderately alkaline     3
#> 9 NA                      2
```
