# Texture triangle class boundaries

Returns the vertices of the texture class polygons of the USDA or FAO
texture triangle, for plotting (see
[`soil_texture_triangle()`](https://tidysoilr.in4metrix.dev/reference/soil_texture_triangle.md))
or for your own classification code. The polygons follow the same rules
as
[`soil_texture_class()`](https://tidysoilr.in4metrix.dev/reference/soil_texture_class.md).

## Usage

``` r
soil_texture_polygons(system = c("usda", "fao"))
```

## Arguments

- system:

  `"usda"` or `"fao"`.

## Value

A tibble with columns `class`, `vertex`, `sand`, `silt` and `clay`
(percentages).

## See also

Other soil texture:
[`soil_texture_class()`](https://tidysoilr.in4metrix.dev/reference/soil_texture_class.md),
[`soil_texture_ilr()`](https://tidysoilr.in4metrix.dev/reference/soil_texture_ilr.md),
[`soil_texture_ilr_inv()`](https://tidysoilr.in4metrix.dev/reference/soil_texture_ilr_inv.md)

## Examples

``` r
polys <- soil_texture_polygons("usda")
head(polys)
#> # A tibble: 6 × 5
#>   class      vertex  sand  silt  clay
#>   <fct>       <int> <dbl> <dbl> <dbl>
#> 1 sand            1    85    15     0
#> 2 sand            2    90     0    10
#> 3 sand            3   100     0     0
#> 4 loamy sand      1    70    30     0
#> 5 loamy sand      2    85     0    15
#> 6 loamy sand      3    90     0    10
unique(polys$class)
#>  [1] sand            loamy sand      sandy loam      loam           
#>  [5] silt loam       silt            sandy clay loam clay loam      
#>  [9] silty clay loam sandy clay      silty clay      clay           
#> 12 Levels: sand loamy sand sandy loam loam silt loam silt ... clay
```
