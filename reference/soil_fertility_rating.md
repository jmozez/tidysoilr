# Rate soil test values against fertility thresholds

Rates each selected soil test value as "very low", "low", "medium",
"high" or "very high" against a threshold table such as
[`soil_fertility_thresholds()`](https://tidysoilr.in4metrix.dev/reference/soil_fertility_thresholds.md).
Name each argument after the `property` it should be rated as, for
example `k = exch_k`.

## Usage

``` r
soil_fertility_rating(.data, ..., thresholds = soil_fertility_thresholds())
```

## Arguments

- .data:

  A data frame.

- ...:

  Name-value pairs: the name is a `property` in `thresholds` and the
  value the column to rate, for example `cec = cec_ph7`. An unnamed
  column is rated as the property of the same name.

- thresholds:

  A threshold table with columns `property`, `low`, `medium`, `high` and
  `very_high`.

## Value

`.data` with one ordered factor column per rated property, named
`<property>_rating`.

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
[`soil_fertility_thresholds()`](https://tidysoilr.in4metrix.dev/reference/soil_fertility_thresholds.md),
[`soil_nutrient_index()`](https://tidysoilr.in4metrix.dev/reference/soil_nutrient_index.md),
[`soil_ph_class()`](https://tidysoilr.in4metrix.dev/reference/soil_ph_class.md)

## Examples

``` r
png_profiles |>
  dplyr::mutate(total_n_pct = total_n / 10) |>
  soil_fertility_rating(cec, total_n = total_n_pct) |>
  dplyr::select(profile, top, cec, cec_rating, total_n_rating)
#> # A tibble: 150 × 5
#>    profile   top   cec cec_rating total_n_rating
#>    <chr>   <dbl> <dbl> <ord>      <ord>         
#>  1 82P0793     0  43.4 very high  medium        
#>  2 82P0793    30  41.5 very high  low           
#>  3 82P0793    70  40.8 very high  very low      
#>  4 82P0793   104  40.7 very high  NA            
#>  5 82P0793   140  16.6 medium     NA            
#>  6 82P0794     0  28.4 high       medium        
#>  7 82P0794    20  18.4 medium     very low      
#>  8 82P0794    46  21.8 medium     very low      
#>  9 82P0794    80  20.5 medium     NA            
#> 10 82P0794    96  20.6 medium     NA            
#> # ℹ 140 more rows
```
