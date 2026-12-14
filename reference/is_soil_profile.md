# Test for tidysoilr classes

Test for tidysoilr classes

## Usage

``` r
is_soil_profile(x)

is_soil_spectra(x)

is_soil_retention(x)
```

## Arguments

- x:

  An object.

## Value

`TRUE` or `FALSE`.

## See also

Other soil classes:
[`soil_as_aqp()`](https://tidysoilr.in4metrix.dev/reference/soil_as_aqp.md),
[`soil_profile()`](https://tidysoilr.in4metrix.dev/reference/soil_profile.md),
[`soil_spectra()`](https://tidysoilr.in4metrix.dev/reference/soil_spectra.md)

## Examples

``` r
prof <- soil_profile(png_profiles, profile, top, bottom)
is_soil_profile(prof)
#> [1] TRUE
is_soil_spectra(prof)
#> [1] FALSE
```
