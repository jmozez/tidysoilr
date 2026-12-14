# Plot soil profiles

Draws one panel per profile with a property plotted against depth, each
layer as a bar from its upper to its lower depth.

## Usage

``` r
# S3 method for class 'soil_profile'
autoplot(object, var, max_profiles = 12, ...)
```

## Arguments

- object:

  A
  [`soil_profile()`](https://tidysoilr.in4metrix.dev/reference/soil_profile.md).

- var:

  \<[`tidy-select`](https://tidyselect.r-lib.org/reference/language.html)\>
  Numeric property to plot.

- max_profiles:

  Maximum number of profiles to draw (the first ones).

- ...:

  Not used.

## Value

A ggplot object.

## See also

Other plots:
[`autoplot.soil_carbon()`](https://tidysoilr.in4metrix.dev/reference/autoplot.soil_carbon.md),
[`autoplot.soil_retention()`](https://tidysoilr.in4metrix.dev/reference/autoplot.soil_retention.md),
[`autoplot.soil_spectra()`](https://tidysoilr.in4metrix.dev/reference/autoplot.soil_spectra.md),
[`soil_texture_triangle()`](https://tidysoilr.in4metrix.dev/reference/soil_texture_triangle.md)

## Examples

``` r
prof <- soil_profile(png_profiles, profile, top, bottom)
autoplot(prof, clay, max_profiles = 6)
```
