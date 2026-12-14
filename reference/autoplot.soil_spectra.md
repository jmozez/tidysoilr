# Plot soil spectra

Draws every spectrum of a `<soil_spectra>` against wavelength.

## Usage

``` r
# S3 method for class 'soil_spectra'
autoplot(object, colour = NULL, ...)
```

## Arguments

- object:

  A
  [`soil_spectra()`](https://tidysoilr.in4metrix.dev/reference/soil_spectra.md)
  table.

- colour:

  \<[`tidy-select`](https://tidyselect.r-lib.org/reference/language.html)\>
  Optional column mapped to line colour (for example clay content).

- ...:

  Not used.

## Value

A ggplot object.

## See also

Other plots:
[`autoplot.soil_carbon()`](https://tidysoilr.in4metrix.dev/reference/autoplot.soil_carbon.md),
[`autoplot.soil_profile()`](https://tidysoilr.in4metrix.dev/reference/autoplot.soil_profile.md),
[`autoplot.soil_retention()`](https://tidysoilr.in4metrix.dev/reference/autoplot.soil_retention.md),
[`soil_texture_triangle()`](https://tidysoilr.in4metrix.dev/reference/soil_texture_triangle.md)

## Examples

``` r
spec <- soil_spectra(soil_nir, dplyr::starts_with("nm_"))
autoplot(spec, colour = clay)

autoplot(soil_savgol(spec, deriv = 1))
```
