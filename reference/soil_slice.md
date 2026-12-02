# Slice profiles into regular depth increments

Splits each profile into regular slices (1 cm by default) and gives
every slice the values of the layer that contains its mid-point, like
[`aqp::dice()`](https://ncss-tech.github.io/aqp/reference/dice-SoilProfileCollection-method.html)
but for plain data frames. Slices below the deepest layer or inside gaps
are dropped.

## Usage

``` r
soil_slice(
  .data,
  ...,
  interval = 1,
  max_depth = NULL,
  id = NULL,
  top = NULL,
  bottom = NULL
)
```

## Arguments

- .data:

  A
  [`soil_profile()`](https://tidysoilr.in4metrix.dev/reference/soil_profile.md)
  or a data frame of layers.

- ...:

  \<[`tidy-select`](https://tidyselect.r-lib.org/reference/language.html)\>
  Columns to carry into the slices. Defaults to every column other than
  the identifier and depths.

- interval:

  Slice thickness, in depth units.

- max_depth:

  Optional maximum depth.

- id, top, bottom:

  \<[`tidy-select`](https://tidyselect.r-lib.org/reference/language.html)\>
  Profile identifier and depth columns. Taken from a `<soil_profile>`
  when not given.

## Value

A `<soil_profile>` with one row per slice and the identifier, `top`,
`bottom` and selected columns.

## See also

Other soil profiles:
[`soil_depth_mean()`](https://tidysoilr.in4metrix.dev/reference/soil_depth_mean.md),
[`soil_profile_check()`](https://tidysoilr.in4metrix.dev/reference/soil_profile_check.md)

## Examples

``` r
prof <- soil_profile(png_profiles, profile, top, bottom)
slices <- soil_slice(prof, clay, oc, interval = 5, max_depth = 100)
head(slices)
#> # A <soil_profile>: 6 × 5
#> # Profiles:         1 (id: profile)
#> # Depths:           0 to 30 (top, bottom)
#>   profile   top bottom  clay    oc
#>   <chr>   <dbl>  <dbl> <dbl> <dbl>
#> 1 82P0793     0      5  48.6  34.7
#> 2 82P0793     5     10  48.6  34.7
#> 3 82P0793    10     15  48.6  34.7
#> 4 82P0793    15     20  48.6  34.7
#> 5 82P0793    20     25  48.6  34.7
#> 6 82P0793    25     30  48.6  34.7
```
