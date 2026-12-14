# Isometric log-ratio coordinates for soil texture

Sand, silt and clay are compositional data: they are constrained to sum
to 100, so ordinary statistics and models applied to them separately can
give impossible predictions. `soil_texture_ilr()` maps each composition
to two unconstrained isometric log-ratio (ilr) coordinates (Egozcue et
al. 2003) using the pivot balances \$\$z_1 =
\sqrt{2/3}\\\ln\left(\frac{sand}{\sqrt{silt \cdot clay}}\right), \quad
z_2 = \sqrt{1/2}\\\ln\left(\frac{silt}{clay}\right).\$\$ Model or
average the coordinates, then map back with
[`soil_texture_ilr_inv()`](https://tidysoilr.in4metrix.dev/reference/soil_texture_ilr_inv.md).
Zeros are replaced by `zero` before the transform and the composition is
closed again.

## Usage

``` r
soil_texture_ilr(
  .data,
  sand,
  silt,
  clay,
  names = c("ilr_1", "ilr_2"),
  zero = 0.5
)
```

## Arguments

- .data:

  A data frame.

- sand, silt, clay:

  \<[`tidy-select`](https://tidyselect.r-lib.org/reference/language.html)\>
  Columns of percentages (0 to 100).

- names:

  Names of the two new columns.

- zero:

  Replacement value (percentage) for zeros and values below it.

## Value

`.data` with two new numeric columns.

## References

Egozcue, J. J., Pawlowsky-Glahn, V., Mateu-Figueras, G. and
Barcelo-Vidal, C. (2003). Isometric logratio transformations for
compositional data analysis. *Mathematical Geology*, 35, 279-300.
[doi:10.1023/A:1023818214614](https://doi.org/10.1023/A%3A1023818214614)

## See also

Other soil texture:
[`soil_texture_class()`](https://tidysoilr.in4metrix.dev/reference/soil_texture_class.md),
[`soil_texture_ilr_inv()`](https://tidysoilr.in4metrix.dev/reference/soil_texture_ilr_inv.md),
[`soil_texture_polygons()`](https://tidysoilr.in4metrix.dev/reference/soil_texture_polygons.md)

## Examples

``` r
tex <- soil_texture_ilr(png_profiles, sand, silt, clay)
tex[c("sand", "silt", "clay", "ilr_1", "ilr_2")]
#> # A tibble: 150 × 5
#>     sand  silt  clay  ilr_1   ilr_2
#>    <dbl> <dbl> <dbl>  <dbl>   <dbl>
#>  1   7.6  43.8  48.6 -1.47  -0.0735
#>  2  16.1  23    60.9 -0.689 -0.689 
#>  3  20.2  17.2  62.6 -0.396 -0.913 
#>  4  23.9  12.7  63.4 -0.140 -1.14  
#>  5  46.4  12.1  41.5  0.594 -0.872 
#>  6  12.1  29.6  58.3 -1.01  -0.479 
#>  7   1.8  22.7  75.5 -2.56  -0.850 
#>  8   0.3  32.1  67.6 -3.70  -0.527 
#>  9   1.4  19.8  78.8 -2.73  -0.977 
#> 10   0.6  12.3  87.1 -3.27  -1.38  
#> # ℹ 140 more rows

# Round trip
soil_texture_ilr_inv(tex, ilr_1, ilr_2)[c("sand_ilr", "silt_ilr", "clay_ilr")]
#> # A tibble: 150 × 3
#>    sand_ilr silt_ilr clay_ilr
#>       <dbl>    <dbl>    <dbl>
#>  1    7.6       43.8     48.6
#>  2   16.1       23       60.9
#>  3   20.2       17.2     62.6
#>  4   23.9       12.7     63.4
#>  5   46.4       12.1     41.5
#>  6   12.1       29.6     58.3
#>  7    1.8       22.7     75.5
#>  8    0.499     32.0     67.5
#>  9    1.4       19.8     78.8
#> 10    0.6       12.3     87.1
#> # ℹ 140 more rows
```
