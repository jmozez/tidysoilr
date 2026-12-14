# Organic carbon stocks on an equivalent soil mass basis

Fixed-depth carbon stocks are biased when bulk density differs between
the soils being compared (for example after tillage, compaction or a
change in land use), because a fixed depth then holds different amounts
of soil. The equivalent soil mass (ESM) approach compares the carbon in
the same mass of fine earth instead (Ellert and Bettany 1995; Wendt and
Hauser 2013), and is recommended by the FAO (2020) protocol for
measuring soil organic carbon change.

For each profile, cumulative fine-earth mass (Mg/ha) and cumulative
organic carbon (Mg C/ha) are computed down the layers, and the carbon
held in each reference mass is interpolated, either linearly (constant
concentration within each layer) or with a monotone cubic spline of
cumulative carbon against cumulative mass (von Haden et al. 2020). The
default reference masses are the smallest masses found at `depths` among
the `reference` profiles, so no profile needs extrapolation; when a
reference mass is deeper than a profile was sampled, the deepest layer's
concentration is extended and the result is flagged.

## Usage

``` r
soil_carbon_esm(
  .data,
  oc,
  bulk_density,
  coarse = NULL,
  depths = 30,
  ref_mass = NULL,
  reference = NULL,
  method = c("cubic", "linear"),
  oc_units = c("g_kg", "percent"),
  coarse_units = c("percent", "fraction"),
  id = NULL,
  top = NULL,
  bottom = NULL
)
```

## Arguments

- .data:

  A
  [`soil_profile()`](https://tidysoilr.in4metrix.dev/reference/soil_profile.md)
  or a data frame of layers, contiguous within each profile.

- oc:

  \<[`tidy-select`](https://tidyselect.r-lib.org/reference/language.html)\>
  Organic carbon.

- bulk_density:

  \<[`tidy-select`](https://tidyselect.r-lib.org/reference/language.html)\>
  Fine-earth bulk density (g/cm3).

- coarse:

  \<[`tidy-select`](https://tidyselect.r-lib.org/reference/language.html)\>
  Optional volumetric coarse fragment content.

- depths:

  Depths (cm) whose soil masses define the reference masses.

- ref_mass:

  Optional reference masses (cumulative fine-earth mass, Mg/ha), used
  instead of `depths`.

- reference:

  Optional profile identifiers that define the reference masses (for
  example the baseline sampling); all profiles by default.

- method:

  `"cubic"` (monotone cubic spline) or `"linear"`.

- oc_units:

  Units of `oc`: `"g_kg"` or `"percent"`.

- coarse_units:

  Units of `coarse`: `"percent"` or `"fraction"`.

- id, top, bottom:

  \<[`tidy-select`](https://tidyselect.r-lib.org/reference/language.html)\>
  Profile identifier and depth columns (cm). Taken from a
  `<soil_profile>` when not given.

## Value

A tibble with one row per profile and reference mass: the identifier,
`depth` (the reference depth, when `depths` is used), `ref_mass`
(Mg/ha), `esm_depth` (the depth at which the profile reaches that mass,
cm), `soc_esm` (Mg C/ha in the reference mass), `soc_fixed` (the
fixed-depth stock to `depth`, for comparison) and `extrapolated`.

## References

Ellert, B. H. and Bettany, J. R. (1995). Calculation of organic matter
and nutrients stored in soils under contrasting management regimes.
Canadian Journal of Soil Science, 75, 529-538.
[doi:10.4141/cjss95-075](https://doi.org/10.4141/cjss95-075)

Wendt, J. W. and Hauser, S. (2013). An equivalent soil mass procedure
for monitoring soil organic carbon in multiple soil layers. European
Journal of Soil Science, 64, 58-65.
[doi:10.1111/ejss.12002](https://doi.org/10.1111/ejss.12002)

von Haden, A. C., Yang, W. H. and DeLucia, E. H. (2020). Soils' dirty
little secret: depth-based comparisons can be inadequate for quantifying
changes in soil organic carbon and other mineral soil properties. Global
Change Biology, 26, 3759-3770.
[doi:10.1111/gcb.15124](https://doi.org/10.1111/gcb.15124)

FAO (2020). A protocol for measurement, monitoring, reporting and
verification of soil organic carbon in agricultural landscapes. GSOC-MRV
Protocol. Food and Agriculture Organization of the United Nations, Rome.
[doi:10.4060/cb0509en](https://doi.org/10.4060/cb0509en)

## See also

Other soil carbon:
[`soil_carbon_stock()`](https://tidysoilr.in4metrix.dev/reference/soil_carbon_stock.md),
[`soil_carbon_total()`](https://tidysoilr.in4metrix.dev/reference/soil_carbon_total.md),
[`soil_spline()`](https://tidysoilr.in4metrix.dev/reference/soil_spline.md)

## Examples

``` r
# Three NCSS profiles from Papua New Guinea with measured bulk density
prof <- png_profiles[png_profiles$profile %in% c("82P0793", "82P0794", "82P0800"), ]
prof$coarse_frag[is.na(prof$coarse_frag)] <- 0
soil_carbon_esm(prof, oc, bulk_density, coarse = coarse_frag,
  depths = c(30, 100), id = profile, top = top, bottom = bottom
)
#> # A tibble: 6 × 7
#>   profile depth ref_mass esm_depth soc_esm soc_fixed extrapolated
#>   <chr>   <dbl>    <dbl>     <dbl>   <dbl>     <dbl> <lgl>       
#> 1 82P0793    30    2968       18.9    110.      163. FALSE       
#> 2 82P0793   100   11106.      66.8    256.      307. FALSE       
#> 3 82P0794    30    2968       23.2    132.      133. FALSE       
#> 4 82P0794   100   11106.      78.0    162.      177. FALSE       
#> 5 82P0800    30    2968       30      193.      185. FALSE       
#> 6 82P0800   100   11106.     100      284.      284. FALSE       
```
