# Scoring functions for soil quality indicators

Linear scoring functions that map an indicator onto a 0 to 1 score for
[`soil_quality_index()`](https://tidysoilr.in4metrix.dev/reference/soil_quality_index.md)
(Andrews et al. 2002):

## Usage

``` r
sqi_more(lower, upper)

sqi_less(lower, upper)

sqi_optimum(lower, low_opt, high_opt, upper)
```

## Arguments

- lower, upper:

  Limits of the scoring function.

- low_opt, high_opt:

  Limits of the optimum range for `sqi_optimum()`.

## Value

An object of class `sqi_scoring`.

## Details

- `sqi_more()`: "more is better" (for example organic carbon or
  aggregate stability): 0 at or below `lower`, 1 at or above `upper`.

- `sqi_less()`: "less is better" (for example bulk density or
  exchangeable sodium): 1 at or below `lower`, 0 at or above `upper`.

- `sqi_optimum()`: "optimum range" (for example pH): 0 outside
  `lower`-`upper`, 1 between `low_opt` and `high_opt`, linear between.

## References

Andrews, S. S., Karlen, D. L. and Mitchell, J. P. (2002). A comparison
of soil quality indexing methods for vegetable production systems in
Northern California. *Agriculture, Ecosystems and Environment*, 90,
25-45.
[doi:10.1016/S0167-8809(01)00174-8](https://doi.org/10.1016/S0167-8809%2801%2900174-8)

## See also

Other soil quality:
[`soil_mds()`](https://tidysoilr.in4metrix.dev/reference/soil_mds.md),
[`soil_quality_index()`](https://tidysoilr.in4metrix.dev/reference/soil_quality_index.md)

## Examples

``` r
sqi_more(5, 30)
#> <sqi_scoring> more is better: lower =  5, upper = 30
sqi_less(1.1, 1.6)
#> <sqi_scoring> less is better: lower = 1.1, upper = 1.6
sqi_optimum(4.5, 5.5, 7, 8.5)
#> <sqi_scoring> optimum: lower = 4.5, low_opt = 5.5, high_opt = 7.0, upper = 8.5
```
