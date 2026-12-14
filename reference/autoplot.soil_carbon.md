# Plot soil carbon stocks

Draws the organic carbon stock of each profile to a fixed depth, from
[`soil_carbon_total()`](https://tidysoilr.in4metrix.dev/reference/soil_carbon_total.md),
largest first. Profiles whose layers cover only part of the depth
interval are drawn lighter and marked, because their stock is an
underestimate; profiles without a stock are left out and counted in the
caption.

## Usage

``` r
# S3 method for class 'soil_carbon'
autoplot(object, max_profiles = 40, ...)
```

## Arguments

- object:

  A `<soil_carbon>` from
  [`soil_carbon_total()`](https://tidysoilr.in4metrix.dev/reference/soil_carbon_total.md).

- max_profiles:

  Maximum number of profiles to draw (the largest stocks).

- ...:

  Not used.

## Value

A ggplot object.

## See also

Other plots:
[`autoplot.soil_profile()`](https://tidysoilr.in4metrix.dev/reference/autoplot.soil_profile.md),
[`autoplot.soil_retention()`](https://tidysoilr.in4metrix.dev/reference/autoplot.soil_retention.md),
[`autoplot.soil_spectra()`](https://tidysoilr.in4metrix.dev/reference/autoplot.soil_spectra.md),
[`soil_texture_triangle()`](https://tidysoilr.in4metrix.dev/reference/soil_texture_triangle.md)

## Examples

``` r
stocks <- soil_profile(png_profiles, profile, top, bottom) |>
  soil_carbon_stock(oc, bulk_density, coarse = coarse_frag) |>
  soil_carbon_total(soc_stock, from = 0, to = 30)
autoplot(stocks)
```
