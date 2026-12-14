# Bulk density from core samples

Computes dry bulk density from the oven-dry mass and volume of a core
and, when the mass of coarse fragments (\> 2 mm) is known, the
fine-earth bulk density and the volumetric coarse fragment content.
Fine-earth bulk density is the value needed for carbon stocks (Poeplau
et al. 2017).

## Usage

``` r
soil_bulk_density(
  .data,
  dry_mass,
  volume,
  coarse_mass = NULL,
  coarse_density = 2.65
)
```

## Arguments

- .data:

  A data frame with one row per core.

- dry_mass:

  \<[`tidy-select`](https://tidyselect.r-lib.org/reference/language.html)\>
  Oven-dry mass of the whole sample (g).

- volume:

  \<[`tidy-select`](https://tidyselect.r-lib.org/reference/language.html)\>
  Core volume (cm3).

- coarse_mass:

  \<[`tidy-select`](https://tidyselect.r-lib.org/reference/language.html)\>
  Optional mass of coarse fragments (g).

- coarse_density:

  Density of the coarse fragments (g/cm3).

## Value

`.data` with `bulk_density` (g/cm3) and, when `coarse_mass` is given,
`fine_earth_bd` (g/cm3) and `coarse_vol` (volume fraction).

## References

Poeplau, C., Vos, C. and Don, A. (2017). Soil organic carbon stocks are
systematically overestimated by misuse of the parameters bulk density
and rock fragment content. *SOIL*, 3, 61-66.
[doi:10.5194/soil-3-61-2017](https://doi.org/10.5194/soil-3-61-2017)

## See also

Other soil physics:
[`soil_porosity()`](https://tidysoilr.in4metrix.dev/reference/soil_porosity.md),
[`soil_ptf_bd()`](https://tidysoilr.in4metrix.dev/reference/soil_ptf_bd.md),
[`soil_ptf_saxton()`](https://tidysoilr.in4metrix.dev/reference/soil_ptf_saxton.md)

## Examples

``` r
cores <- data.frame(core = 1:3, mass = c(130, 142, 118), vol = 100,
  stones = c(0, 12, 5))
soil_bulk_density(cores, dry_mass = mass, volume = vol, coarse_mass = stones)
#>   core mass vol stones bulk_density fine_earth_bd coarse_vol
#> 1    1  130 100      0         1.30      1.300000 0.00000000
#> 2    2  142 100     12         1.42      1.361660 0.04528302
#> 3    3  118 100      5         1.18      1.151731 0.01886792
```
