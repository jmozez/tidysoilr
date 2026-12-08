# Minimum data set of soil quality indicators by principal components

Selects a minimum data set (MDS) of indicators with the principal
component procedure of Andrews et al. (2002): indicators are
standardised, principal components with eigenvalues of at least
`eigen_min` are kept, and in each component the indicators with absolute
loadings within `within` (10 percent) of the largest are highly
weighted. When several highly weighted indicators in a component are
correlated (\|r\| \> `max_cor`), only the one with the largest loading
is kept. Each selected indicator is weighted by the share of variance
explained by its component, ready for
[`soil_quality_index()`](https://tidysoilr.in4metrix.dev/reference/soil_quality_index.md).

## Usage

``` r
soil_mds(.data, ..., eigen_min = 1, within = 0.1, max_cor = 0.6)
```

## Arguments

- .data:

  A data frame.

- ...:

  \<[`tidy-select`](https://tidyselect.r-lib.org/reference/language.html)\>
  Numeric indicator columns.

- eigen_min:

  Minimum eigenvalue of retained components.

- within:

  Relative tolerance for highly weighted loadings.

- max_cor:

  Correlation above which highly weighted indicators are treated as
  redundant.

## Value

A tibble with one row per retained component and highly weighted
indicator: `component`, `eigenvalue`, `variance` (proportion),
`indicator`, `loading`, `selected` and `weight` (for selected
indicators).

## References

Andrews, S. S., Karlen, D. L. and Mitchell, J. P. (2002). A comparison
of soil quality indexing methods for vegetable production systems in
Northern California. *Agriculture, Ecosystems and Environment*, 90,
25-45.
[doi:10.1016/S0167-8809(01)00174-8](https://doi.org/10.1016/S0167-8809%2801%2900174-8)

## See also

Other soil quality:
[`soil_quality_index()`](https://tidysoilr.in4metrix.dev/reference/soil_quality_index.md),
[`sqi_more()`](https://tidysoilr.in4metrix.dev/reference/sqi_more.md)

## Examples

``` r
mds <- soil_mds(soil_quality_trial, oc:agg_stability)
mds
#> # A tibble: 4 × 7
#>   component eigenvalue variance indicator     loading selected weight
#>   <chr>          <dbl>    <dbl> <chr>           <dbl> <lgl>     <dbl>
#> 1 PC1             3.55    0.507 agg_stability  -0.476 TRUE      0.764
#> 2 PC1             3.55    0.507 bulk_density    0.464 FALSE    NA    
#> 3 PC1             3.55    0.507 oc             -0.435 FALSE    NA    
#> 4 PC2             1.10    0.157 ph             -0.884 TRUE      0.236
w <- with(mds[mds$selected, ], tapply(weight, indicator, sum))
w
#> agg_stability            ph 
#>     0.7636377     0.2363623 
```
