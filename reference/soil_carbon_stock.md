# Soil organic carbon stock of each layer

Computes the organic carbon stock of each layer in Mg C/ha (t/ha) as
\$\$SOC = OC \times \rho_b \times d \times (1 - CF) / 10,\$\$ with OC in
g/kg, fine-earth bulk density \\\rho_b\\ in g/cm3, layer thickness \\d\\
in cm and volumetric coarse fragment fraction CF (Poeplau et al. 2017).
Sum the layers over a fixed depth with
[`soil_carbon_total()`](https://tidysoilr.in4metrix.dev/reference/soil_carbon_total.md).

## Usage

``` r
soil_carbon_stock(
  .data,
  oc,
  bulk_density,
  coarse = NULL,
  oc_units = c("g_kg", "percent"),
  coarse_units = c("percent", "fraction"),
  top = NULL,
  bottom = NULL,
  .name = "soc_stock"
)
```

## Arguments

- .data:

  A
  [`soil_profile()`](https://tidysoilr.in4metrix.dev/reference/soil_profile.md)
  or a data frame of layers.

- oc:

  \<[`tidy-select`](https://tidyselect.r-lib.org/reference/language.html)\>
  Organic carbon.

- bulk_density:

  \<[`tidy-select`](https://tidyselect.r-lib.org/reference/language.html)\>
  Fine-earth bulk density (g/cm3).

- coarse:

  \<[`tidy-select`](https://tidyselect.r-lib.org/reference/language.html)\>
  Optional volumetric coarse fragment content.

- oc_units:

  Units of `oc`: `"g_kg"` or `"percent"`.

- coarse_units:

  Units of `coarse`: `"percent"` or `"fraction"`.

- top, bottom:

  \<[`tidy-select`](https://tidyselect.r-lib.org/reference/language.html)\>
  Depth columns (cm). Taken from a `<soil_profile>` when not given.

- .name:

  Name of the new column.

## Value

`.data` with a new column of carbon stock (Mg C/ha).

## References

Poeplau, C., Vos, C. and Don, A. (2017). Soil organic carbon stocks are
systematically overestimated by misuse of the parameters bulk density
and rock fragment content. *SOIL*, 3, 61-66.
[doi:10.5194/soil-3-61-2017](https://doi.org/10.5194/soil-3-61-2017)

## See also

Other soil carbon:
[`soil_carbon_esm()`](https://tidysoilr.in4metrix.dev/reference/soil_carbon_esm.md),
[`soil_carbon_total()`](https://tidysoilr.in4metrix.dev/reference/soil_carbon_total.md),
[`soil_spline()`](https://tidysoilr.in4metrix.dev/reference/soil_spline.md)

## Examples

``` r
prof <- soil_profile(png_profiles, profile, top, bottom)
prof |>
  soil_carbon_stock(oc, bulk_density, coarse = coarse_frag) |>
  dplyr::select(profile, top, bottom, oc, bulk_density, soc_stock)
#> # A <soil_profile>: 150 × 6
#> # Profiles:         32 (id: profile)
#> # Depths:           0 to 402 (top, bottom)
#>    profile   top bottom    oc bulk_density soc_stock
#>    <chr>   <dbl>  <dbl> <dbl>        <dbl>     <dbl>
#>  1 82P0793     0     30  34.7         1.57     163. 
#>  2 82P0793    30     70  14.2         1.74      98.8
#>  3 82P0793    70    104   7.9         1.87      50.2
#>  4 82P0793   104    140   5.5         1.88      37.2
#>  5 82P0793   140    190   2.7         1.65      19.4
#>  6 82P0794     0     20  50           1.25     125  
#>  7 82P0794    20     46   5.7         1.44      21.3
#>  8 82P0794    46     80   3.3         1.52      17.1
#>  9 82P0794    80     96   4.8         1.54      11.8
#> 10 82P0794    96    132   3.5         1.59      20.0
#> # ℹ 140 more rows
```
