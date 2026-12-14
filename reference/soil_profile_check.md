# Check soil profiles for depth errors

Lists layers whose depths are missing or inverted, and gaps or overlaps
between consecutive layers of the same profile. Run it before
[`soil_spline()`](https://tidysoilr.in4metrix.dev/reference/soil_spline.md),
[`soil_carbon_stock()`](https://tidysoilr.in4metrix.dev/reference/soil_carbon_stock.md)
or
[`soil_depth_mean()`](https://tidysoilr.in4metrix.dev/reference/soil_depth_mean.md),
which assume contiguous, non-overlapping layers.

## Usage

``` r
soil_profile_check(.data, id = NULL, top = NULL, bottom = NULL)
```

## Arguments

- .data:

  A
  [`soil_profile()`](https://tidysoilr.in4metrix.dev/reference/soil_profile.md)
  or a data frame of layers.

- id, top, bottom:

  \<[`tidy-select`](https://tidyselect.r-lib.org/reference/language.html)\>
  Profile identifier and depth columns. Taken from a `<soil_profile>`
  when not given.

## Value

A tibble with one row per problem and columns `id`, `top`, `bottom`,
`issue` (`"missing depth"`, `"inverted depths"`, `"gap"` or `"overlap"`)
and `size` (the size of the gap or overlap, in depth units). It has zero
rows when no problems are found.

## See also

Other soil profiles:
[`soil_depth_mean()`](https://tidysoilr.in4metrix.dev/reference/soil_depth_mean.md),
[`soil_slice()`](https://tidysoilr.in4metrix.dev/reference/soil_slice.md)

## Examples

``` r
prof <- soil_profile(png_profiles, profile, top, bottom)
soil_profile_check(prof)
#> # A tibble: 2 × 5
#>   id       top bottom issue  size
#>   <chr>  <dbl>  <dbl> <chr> <dbl>
#> 1 PG0001    15     30 gap      15
#> 2 PG0018    23     45 gap      22

bad <- data.frame(id = "A", top = c(0, 10, 25), bottom = c(10, 20, 22))
soil_profile_check(bad, id = id, top = top, bottom = bottom)
#> # A tibble: 2 × 5
#>   id      top bottom issue            size
#>   <chr> <dbl>  <dbl> <chr>           <dbl>
#> 1 A        25     22 inverted depths     3
#> 2 A        20     25 gap                 5
```
