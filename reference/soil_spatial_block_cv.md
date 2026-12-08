# Spatial block cross-validation

Splits samples into `v` folds by square spatial blocks, so that each
assessment set is spatially separated from its analysis set (Roberts et
al. 2017). This gives honest estimates of how well a digital soil
mapping model predicts at unsampled locations. Blocks are assigned to
folds so that folds hold similar numbers of samples.

## Usage

``` r
soil_spatial_block_cv(.data, lon = NULL, lat = NULL, v = 5, block_size = NULL)
```

## Arguments

- .data:

  A data frame or an `sf` POINT layer.

- lon, lat:

  \<[`tidy-select`](https://tidyselect.r-lib.org/reference/language.html)\>
  Coordinate columns (ignored for `sf` input).

- v:

  Number of folds.

- block_size:

  Block edge length in coordinate units (decimal degrees or metres).
  Defaults to a size giving about `4 * v` blocks across the larger
  extent.

## Value

An `rset` of class `soil_spatial_block_cv` with columns `splits` and
`id`.

## References

Roberts, D. R., Bahn, V., Ciuti, S. et al. (2017). Cross-validation
strategies for data with temporal, spatial, hierarchical, or
phylogenetic structure. *Ecography*, 40, 913-929.
[doi:10.1111/ecog.02881](https://doi.org/10.1111/ecog.02881)

## See also

Other resampling:
[`soil_kennard_stone()`](https://tidysoilr.in4metrix.dev/reference/soil_kennard_stone.md),
[`soil_profile_cv()`](https://tidysoilr.in4metrix.dev/reference/soil_profile_cv.md)

## Examples

``` r
set.seed(1)
folds <- soil_spatial_block_cv(png_profiles, lon = lon, lat = lat, v = 3)
folds
#> #  Spatial block cross-validation: 3 folds, block size 1.587
#> # A tibble: 3 × 2
#>   splits           id   
#>   <list>           <chr>
#> 1 <split [124/26]> Fold1
#> 2 <split [52/98]>  Fold2
#> 3 <split [124/26]> Fold3
```
