# Total porosity, air-filled porosity and water-filled pore space

Total porosity is \\1 - \rho_b / \rho_s\\. When volumetric water content
is given, air-filled porosity (porosity minus water content) and
water-filled pore space (water content divided by porosity) are added.

## Usage

``` r
soil_porosity(.data, bulk_density, particle_density = 2.65, water = NULL)
```

## Arguments

- .data:

  A data frame.

- bulk_density:

  \<[`tidy-select`](https://tidyselect.r-lib.org/reference/language.html)\>
  Bulk density (g/cm3).

- particle_density:

  Particle density (g/cm3); 2.65 is the usual value for mineral soils.

- water:

  \<[`tidy-select`](https://tidyselect.r-lib.org/reference/language.html)\>
  Optional volumetric water content (m3/m3).

## Value

`.data` with `porosity` and, when `water` is given, `air_filled` and
`wfps` (all as fractions).

## See also

Other soil physics:
[`soil_bulk_density()`](https://tidysoilr.in4metrix.dev/reference/soil_bulk_density.md),
[`soil_ptf_bd()`](https://tidysoilr.in4metrix.dev/reference/soil_ptf_bd.md),
[`soil_ptf_saxton()`](https://tidysoilr.in4metrix.dev/reference/soil_ptf_saxton.md)

## Examples

``` r
df <- data.frame(bd = c(1.1, 1.3, 1.5), theta = c(0.30, 0.35, 0.25))
soil_porosity(df, bulk_density = bd, water = theta)
#>    bd theta  porosity air_filled      wfps
#> 1 1.1  0.30 0.5849057  0.2849057 0.5129032
#> 2 1.3  0.35 0.5094340  0.1594340 0.6870370
#> 3 1.5  0.25 0.4339623  0.1839623 0.5760870
```
