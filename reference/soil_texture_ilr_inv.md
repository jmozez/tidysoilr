# Back-transform isometric log-ratio coordinates to sand, silt and clay

The inverse of
[`soil_texture_ilr()`](https://tidysoilr.in4metrix.dev/reference/soil_texture_ilr.md).

## Usage

``` r
soil_texture_ilr_inv(
  .data,
  ilr_1,
  ilr_2,
  names = c("sand_ilr", "silt_ilr", "clay_ilr")
)
```

## Arguments

- .data:

  A data frame.

- ilr_1, ilr_2:

  \<[`tidy-select`](https://tidyselect.r-lib.org/reference/language.html)\>
  The two ilr coordinate columns.

- names:

  Names of the three new columns (sand, silt and clay).

## Value

`.data` with three new columns of percentages summing to 100.

## See also

Other soil texture:
[`soil_texture_class()`](https://tidysoilr.in4metrix.dev/reference/soil_texture_class.md),
[`soil_texture_ilr()`](https://tidysoilr.in4metrix.dev/reference/soil_texture_ilr.md),
[`soil_texture_polygons()`](https://tidysoilr.in4metrix.dev/reference/soil_texture_polygons.md)

## Examples

``` r
df <- data.frame(ilr_1 = c(-1, 0, 1), ilr_2 = c(0.5, 0, -0.5))
soil_texture_ilr_inv(df, ilr_1, ilr_2)
#>   ilr_1 ilr_2 sand_ilr silt_ilr clay_ilr
#> 1    -1   0.5 12.14114 58.84448 29.01437
#> 2     0   0.0 33.33333 33.33333 33.33333
#> 3     1  -0.5 61.54685 12.69871 25.75444
```
