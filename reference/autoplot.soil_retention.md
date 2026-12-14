# Plot fitted water retention curves

Draws the measured points and fitted van Genuchten curves of a
`<soil_retention>`, with suction on a log scale (points at zero suction
are drawn at the smallest positive suction).

## Usage

``` r
# S3 method for class 'soil_retention'
autoplot(object, ...)
```

## Arguments

- object:

  A `<soil_retention>` from
  [`soil_vg_fit()`](https://tidysoilr.in4metrix.dev/reference/soil_vg_fit.md).

- ...:

  Not used.

## Value

A ggplot object.

## See also

Other plots:
[`autoplot.soil_carbon()`](https://tidysoilr.in4metrix.dev/reference/autoplot.soil_carbon.md),
[`autoplot.soil_profile()`](https://tidysoilr.in4metrix.dev/reference/autoplot.soil_profile.md),
[`autoplot.soil_spectra()`](https://tidysoilr.in4metrix.dev/reference/autoplot.soil_spectra.md),
[`soil_texture_triangle()`](https://tidysoilr.in4metrix.dev/reference/soil_texture_triangle.md)

## Examples

``` r
fits <- soil_vg_fit(soil_retention_lab, h_cm, theta, .by = sample)
autoplot(fits)
```
