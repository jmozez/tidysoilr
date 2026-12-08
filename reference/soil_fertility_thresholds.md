# Default fertility rating thresholds

Rating limits for common soil test values, after the widely used limits
of Metson (1961) as tabulated by Landon (1991) and Hazelton and Murphy
(2016). Each row gives the lower limits of the "low", "medium", "high"
and "very high" classes; values below `low` are "very low". Edit the
table or supply your own, with the same columns, to use local
calibrations.

## Usage

``` r
soil_fertility_thresholds()
```

## Value

A tibble with columns `property`, `units`, `low`, `medium`, `high` and
`very_high`.

## References

Metson, A. J. (1961). *Methods of Chemical Analysis for Soil Survey
Samples*. New Zealand Soil Bureau Bulletin 12. Government Printer,
Wellington.

Landon, J. R. (ed.) (1991). *Booker Tropical Soil Manual*. Longman,
Harlow.

Hazelton, P. and Murphy, B. (2016). *Interpreting Soil Test Results:
What Do All the Numbers Mean?*, 3rd edition. CSIRO Publishing,
Melbourne.

## See also

Other soil fertility:
[`soil_base_saturation()`](https://tidysoilr.in4metrix.dev/reference/soil_base_saturation.md),
[`soil_fertility_rating()`](https://tidysoilr.in4metrix.dev/reference/soil_fertility_rating.md),
[`soil_nutrient_index()`](https://tidysoilr.in4metrix.dev/reference/soil_nutrient_index.md),
[`soil_ph_class()`](https://tidysoilr.in4metrix.dev/reference/soil_ph_class.md)

## Examples

``` r
soil_fertility_thresholds()
#> # A tibble: 7 × 6
#>   property        units        low medium  high very_high
#>   <chr>           <chr>      <dbl>  <dbl> <dbl>     <dbl>
#> 1 cec             cmol(+)/kg   6     12    25          40
#> 2 ca              cmol(+)/kg   2      5    10          20
#> 3 mg              cmol(+)/kg   0.3    1     3           8
#> 4 k               cmol(+)/kg   0.2    0.3   0.7         2
#> 5 na              cmol(+)/kg   0.1    0.3   0.7         2
#> 6 base_saturation %           20     40    60          80
#> 7 total_n         %            0.1    0.2   0.5         1
```
