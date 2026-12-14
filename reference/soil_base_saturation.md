# Exchangeable bases, base saturation and sodicity

From exchangeable cations (cmol(+)/kg) and the cation exchange capacity
computes the sum of bases, base saturation, exchangeable sodium
percentage (ESP) and the Ca:Mg ratio. When exchangeable acidity (Al + H)
is given, the effective CEC (ECEC = bases + acidity) and the aluminium
(acidity) saturation of the ECEC are added; acidity saturation above
about 60 percent indicates likely aluminium toxicity for many crops.

## Usage

``` r
soil_base_saturation(.data, ca, mg, k, na, cec, acidity = NULL)
```

## Arguments

- .data:

  A data frame.

- ca, mg, k, na:

  \<[`tidy-select`](https://tidyselect.r-lib.org/reference/language.html)\>
  Exchangeable calcium, magnesium, potassium and sodium (cmol(+)/kg).

- cec:

  \<[`tidy-select`](https://tidyselect.r-lib.org/reference/language.html)\>
  Cation exchange capacity (cmol(+)/kg), usually at pH 7.

- acidity:

  \<[`tidy-select`](https://tidyselect.r-lib.org/reference/language.html)\>
  Optional exchangeable acidity (Al + H, cmol(+)/kg).

## Value

`.data` with `sum_bases`, `base_saturation` (percent), `esp` (percent),
`ca_mg_ratio` and, with `acidity`, `ecec` and `acid_saturation`
(percent).

## References

Hazelton, P. and Murphy, B. (2016). *Interpreting Soil Test Results:
What Do All the Numbers Mean?*, 3rd edition. CSIRO Publishing,
Melbourne.

## See also

Other soil fertility:
[`soil_fertility_rating()`](https://tidysoilr.in4metrix.dev/reference/soil_fertility_rating.md),
[`soil_fertility_thresholds()`](https://tidysoilr.in4metrix.dev/reference/soil_fertility_thresholds.md),
[`soil_nutrient_index()`](https://tidysoilr.in4metrix.dev/reference/soil_nutrient_index.md),
[`soil_ph_class()`](https://tidysoilr.in4metrix.dev/reference/soil_ph_class.md)

## Examples

``` r
df <- data.frame(ca = c(8, 2.1), mg = c(3, 0.8), k = c(0.6, 0.2),
  na = c(0.3, 0.1), cec = c(18, 12), al_h = c(0.1, 2.5))
soil_base_saturation(df, ca, mg, k, na, cec, acidity = al_h)
#>    ca  mg   k  na cec al_h sum_bases base_saturation       esp ca_mg_ratio ecec
#> 1 8.0 3.0 0.6 0.3  18  0.1      11.9        66.11111 1.6666667    2.666667 12.0
#> 2 2.1 0.8 0.2 0.1  12  2.5       3.2        26.66667 0.8333333    2.625000  5.7
#>   acid_saturation
#> 1       0.8333333
#> 2      43.8596491
```
