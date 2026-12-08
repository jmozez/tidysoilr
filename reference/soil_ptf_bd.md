# Bulk density pedotransfer functions from organic carbon

Bulk density is often missing from legacy profile data but is needed for
carbon stocks. These widely used pedotransfer functions predict it from
organic carbon (OC, percent):

## Usage

``` r
soil_ptf_bd(
  .data,
  oc,
  method = c("manrique_jones", "alexander", "honeysett_ratkowsky", "adams"),
  mineral_bd = 1.64,
  .name = "bd_ptf"
)
```

## Arguments

- .data:

  A data frame.

- oc:

  \<[`tidy-select`](https://tidyselect.r-lib.org/reference/language.html)\>
  Organic carbon (percent, g/100 g). Divide g/kg by 10.

- method:

  One of the methods above.

- mineral_bd:

  Mineral bulk density (g/cm3) for `method = "adams"`.

- .name:

  Name of the new column.

## Value

`.data` with a new column of predicted bulk density (g/cm3).

## Details

- `"manrique_jones"`: \\1.660 - 0.318\sqrt{OC}\\ (Manrique and Jones
  1991).

- `"alexander"`: \\1.72 - 0.294\sqrt{OC}\\ (Alexander 1980).

- `"honeysett_ratkowsky"`: \\1 / (0.548 + 0.0588\\OC)\\ (Honeysett and
  Ratkowsky 1989).

- `"adams"`: \\100 / (OM / 0.244 + (100 - OM) / \rho_m)\\, with \\OM =
  1.724\\OC\\ and mineral bulk density \\\rho_m\\ (Adams 1973).

Their performance varies widely between regions (De Vos et al. 2005);
check them against local measurements where possible.

## References

De Vos, B., Van Meirvenne, M., Quataert, P., Deckers, J. and Muys, B.
(2005). Predictive quality of pedotransfer functions for estimating bulk
density of forest soils. *Soil Science Society of America Journal*, 69,
500-510.
[doi:10.2136/sssaj2005.0500](https://doi.org/10.2136/sssaj2005.0500)

## See also

Other soil physics:
[`soil_bulk_density()`](https://tidysoilr.in4metrix.dev/reference/soil_bulk_density.md),
[`soil_porosity()`](https://tidysoilr.in4metrix.dev/reference/soil_porosity.md),
[`soil_ptf_saxton()`](https://tidysoilr.in4metrix.dev/reference/soil_ptf_saxton.md)

Other pedotransfer functions:
[`soil_ptf_saxton()`](https://tidysoilr.in4metrix.dev/reference/soil_ptf_saxton.md)

## Examples

``` r
png_profiles |>
  dplyr::mutate(oc_pct = oc / 10) |>
  soil_ptf_bd(oc_pct) |>
  dplyr::select(profile, top, oc_pct, bulk_density, bd_ptf)
#> # A tibble: 150 × 5
#>    profile   top oc_pct bulk_density bd_ptf
#>    <chr>   <dbl>  <dbl>        <dbl>  <dbl>
#>  1 82P0793     0   3.47         1.57  1.07 
#>  2 82P0793    30   1.42         1.74  1.28 
#>  3 82P0793    70   0.79         1.87  1.38 
#>  4 82P0793   104   0.55         1.88  1.42 
#>  5 82P0793   140   0.27         1.65  1.49 
#>  6 82P0794     0   5            1.25  0.949
#>  7 82P0794    20   0.57         1.44  1.42 
#>  8 82P0794    46   0.33         1.52  1.48 
#>  9 82P0794    80   0.48         1.54  1.44 
#> 10 82P0794    96   0.35         1.59  1.47 
#> # ℹ 140 more rows
```
