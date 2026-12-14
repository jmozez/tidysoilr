# Parker's nutrient index

Summarises the fertility status of an area from the ratings of many
samples with the nutrient index of Parker et al. (1951): \$\$NI =
\frac{1 \times N_L + 2 \times N_M + 3 \times N_H}{N_L + N_M + N_H},\$\$
where \\N_L\\, \\N_M\\ and \\N_H\\ are the numbers of samples rated low,
medium and high. Five-class ratings are collapsed ("very low" counts as
low and "very high" as high). An index below 1.67 is rated low, 1.67 to
2.33 medium and above 2.33 high.

## Usage

``` r
soil_nutrient_index(.data, rating, .by = NULL)
```

## Arguments

- .data:

  A data frame.

- rating:

  \<[`tidy-select`](https://tidyselect.r-lib.org/reference/language.html)\>
  A rating column, for example from
  [`soil_fertility_rating()`](https://tidysoilr.in4metrix.dev/reference/soil_fertility_rating.md).

- .by:

  \<[`tidy-select`](https://tidyselect.r-lib.org/reference/language.html)\>
  Optional grouping columns (for example district or land use).

## Value

A tibble with one row per group: `n_low`, `n_medium`, `n_high`,
`nutrient_index` and `status`.

## References

Parker, F. W., Nelson, W. L., Winters, E. and Miles, I. E. (1951). The
broad interpretation and application of soil test information. *Agronomy
Journal*, 43, 105-112.
[doi:10.2134/agronj1951.00021962004300030001x](https://doi.org/10.2134/agronj1951.00021962004300030001x)

## See also

Other soil fertility:
[`soil_base_saturation()`](https://tidysoilr.in4metrix.dev/reference/soil_base_saturation.md),
[`soil_fertility_rating()`](https://tidysoilr.in4metrix.dev/reference/soil_fertility_rating.md),
[`soil_fertility_thresholds()`](https://tidysoilr.in4metrix.dev/reference/soil_fertility_thresholds.md),
[`soil_ph_class()`](https://tidysoilr.in4metrix.dev/reference/soil_ph_class.md)

## Examples

``` r
png_profiles |>
  soil_fertility_rating(cec) |>
  soil_nutrient_index(cec_rating, .by = wrb_group)
#> # A tibble: 14 × 6
#>    wrb_group n_low n_medium n_high nutrient_index status
#>    <chr>     <int>    <int>  <int>          <dbl> <fct> 
#>  1 NA            7       20     19           2.26 medium
#>  2 Phaeozem      0        1      3           2.75 high  
#>  3 Leptosol      0        0      2           3    high  
#>  4 Lixisol       4        5      0           1.56 low   
#>  5 Acrisol       1        9      4           2.21 medium
#>  6 Andosol       0        2     11           2.85 high  
#>  7 Umbrisol      6        1      1           1.38 low   
#>  8 Fluvisol      1        5      4           2.3  medium
#>  9 Nitisol       0        4      2           2.33 high  
#> 10 Vertisol      0        1      8           2.89 high  
#> 11 Cambisol      0        4      6           2.6  high  
#> 12 Ferralsol     3        3      0           1.5  low   
#> 13 Histosol      0        0      1           3    high  
#> 14 Luvisol       0        0      4           3    high  
```
