# Soil texture class from sand, silt and clay

Assigns each sample to a texture class of the USDA texture triangle (12
classes; Soil Science Division Staff 2017) or the FAO texture triangle
used for the FAO-UNESCO Soil Map of the World and the Harmonized World
Soil Database (5 classes: coarse, medium, medium fine, fine and very
fine). Fractions are rescaled to sum to 100 first, with a warning when
the sum is far from 100.

## Usage

``` r
soil_texture_class(
  .data,
  sand,
  silt,
  clay,
  system = c("usda", "fao"),
  .name = "texture",
  normalise = TRUE
)
```

## Arguments

- .data:

  A data frame.

- sand, silt, clay:

  \<[`tidy-select`](https://tidyselect.r-lib.org/reference/language.html)\>
  Columns of percentages (0 to 100).

- system:

  `"usda"` or `"fao"`.

- .name:

  Name of the new column.

- normalise:

  Rescale the three fractions to sum to 100?

## Value

`.data` with a new factor column (named by `.name`) of texture classes,
in the order of the classes on the triangle.

## Details

The USDA classes use the sand (0.05 to 2 mm), silt (0.002 to 0.05 mm)
and clay (\< 0.002 mm) limits of the USDA system. Data measured with the
0.063 mm sand limit of the FAO and ISO systems give slightly different
classes near the boundaries.

## References

Soil Science Division Staff (2017). *Soil Survey Manual*. USDA Handbook
18. Government Printing Office, Washington, DC.

FAO (2006). *Guidelines for Soil Description*, 4th edition. FAO, Rome.

FAO/IIASA/ISRIC/ISSCAS/JRC (2012). *Harmonized World Soil Database*
(version 1.2). FAO, Rome and IIASA, Laxenburg.

## See also

Other soil texture:
[`soil_texture_ilr()`](https://tidysoilr.in4metrix.dev/reference/soil_texture_ilr.md),
[`soil_texture_ilr_inv()`](https://tidysoilr.in4metrix.dev/reference/soil_texture_ilr_inv.md),
[`soil_texture_polygons()`](https://tidysoilr.in4metrix.dev/reference/soil_texture_polygons.md)

## Examples

``` r
png_profiles |>
  soil_texture_class(sand, silt, clay) |>
  soil_texture_class(sand, silt, clay, system = "fao", .name = "fao_texture") |>
  dplyr::select(profile, top, sand, silt, clay, texture, fao_texture)
#> # A tibble: 150 × 7
#>    profile   top  sand  silt  clay texture    fao_texture
#>    <chr>   <dbl> <dbl> <dbl> <dbl> <fct>      <fct>      
#>  1 82P0793     0   7.6  43.8  48.6 silty clay fine       
#>  2 82P0793    30  16.1  23    60.9 clay       very fine  
#>  3 82P0793    70  20.2  17.2  62.6 clay       very fine  
#>  4 82P0793   104  23.9  12.7  63.4 clay       very fine  
#>  5 82P0793   140  46.4  12.1  41.5 sandy clay fine       
#>  6 82P0794     0  12.1  29.6  58.3 clay       fine       
#>  7 82P0794    20   1.8  22.7  75.5 clay       very fine  
#>  8 82P0794    46   0.3  32.1  67.6 clay       very fine  
#>  9 82P0794    80   1.4  19.8  78.8 clay       very fine  
#> 10 82P0794    96   0.6  12.3  87.1 clay       very fine  
#> # ℹ 140 more rows
```
