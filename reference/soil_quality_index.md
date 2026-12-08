# Additive soil quality index

Scores each indicator with a scoring function
([`sqi_more()`](https://tidysoilr.in4metrix.dev/reference/sqi_more.md),
[`sqi_less()`](https://tidysoilr.in4metrix.dev/reference/sqi_more.md) or
[`sqi_optimum()`](https://tidysoilr.in4metrix.dev/reference/sqi_more.md))
and combines the scores into a soil quality index (SQI) between 0 and 1
as their (weighted) mean, following the additive indexing approach of
Andrews et al. (2002). Weights can come from
[`soil_mds()`](https://tidysoilr.in4metrix.dev/reference/soil_mds.md).

## Usage

``` r
soil_quality_index(.data, ..., weights = NULL, na_rm = FALSE, .name = "sqi")
```

## Arguments

- .data:

  A data frame.

- ...:

  Name-value pairs: the name is an indicator column and the value its
  scoring function, for example `oc = sqi_more(5, 30)`.

- weights:

  Optional named numeric vector of weights, one per indicator. Equal
  weights by default.

- na_rm:

  Compute the index from the available scores when some are missing?

- .name:

  Name of the index column.

## Value

`.data` with one `<indicator>_score` column per indicator and the index
column.

## References

Andrews, S. S., Karlen, D. L. and Mitchell, J. P. (2002). A comparison
of soil quality indexing methods for vegetable production systems in
Northern California. *Agriculture, Ecosystems and Environment*, 90,
25-45.
[doi:10.1016/S0167-8809(01)00174-8](https://doi.org/10.1016/S0167-8809%2801%2900174-8)

## See also

Other soil quality:
[`soil_mds()`](https://tidysoilr.in4metrix.dev/reference/soil_mds.md),
[`sqi_more()`](https://tidysoilr.in4metrix.dev/reference/sqi_more.md)

## Examples

``` r
soil_quality_index(soil_quality_trial,
  oc = sqi_more(10, 40),
  bulk_density = sqi_less(1.0, 1.6),
  ph = sqi_optimum(4.5, 5.5, 7, 8.5),
  agg_stability = sqi_more(20, 80)
) |>
  dplyr::group_by(land_use) |>
  dplyr::summarise(sqi = mean(sqi))
#> # A tibble: 3 × 2
#>   land_use      sqi
#>   <fct>       <dbl>
#> 1 forest      0.941
#> 2 food garden 0.587
#> 3 grassland   0.746
```
