# Texture triangle plot

Draws the USDA or FAO texture triangle with its class boundaries and
plots samples on it. Sand increases to the bottom left, silt to the
bottom right and clay to the top, as in the USDA Soil Survey Manual.

## Usage

``` r
soil_texture_triangle(
  .data,
  sand = NULL,
  silt = NULL,
  clay = NULL,
  system = c("usda", "fao"),
  colour = NULL,
  labels = TRUE
)
```

## Arguments

- .data:

  A data frame of samples, or `NULL` for an empty triangle.

- sand, silt, clay:

  \<[`tidy-select`](https://tidyselect.r-lib.org/reference/language.html)\>
  Columns of percentages.

- system:

  `"usda"` or `"fao"`.

- colour:

  \<[`tidy-select`](https://tidyselect.r-lib.org/reference/language.html)\>
  Optional column mapped to point colour.

- labels:

  Label the classes?

## Value

A ggplot object.

## See also

Other plots:
[`autoplot.soil_carbon()`](https://tidysoilr.in4metrix.dev/reference/autoplot.soil_carbon.md),
[`autoplot.soil_profile()`](https://tidysoilr.in4metrix.dev/reference/autoplot.soil_profile.md),
[`autoplot.soil_retention()`](https://tidysoilr.in4metrix.dev/reference/autoplot.soil_retention.md),
[`autoplot.soil_spectra()`](https://tidysoilr.in4metrix.dev/reference/autoplot.soil_spectra.md)

## Examples

``` r
soil_texture_triangle(png_profiles, sand, silt, clay, colour = wrb_group)

soil_texture_triangle(NULL, system = "fao")
```
