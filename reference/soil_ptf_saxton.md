# Saxton and Rawls (2006) pedotransfer functions

Estimates soil water characteristics and saturated hydraulic
conductivity from sand, clay and organic matter with the equations of
Saxton and Rawls (2006), fitted to about 2000 USDA soil samples. Results
are for soils at normal density without gravel.

## Usage

``` r
soil_ptf_saxton(.data, sand, clay, om)
```

## Arguments

- .data:

  A data frame.

- sand, clay:

  \<[`tidy-select`](https://tidyselect.r-lib.org/reference/language.html)\>
  Sand and clay (percent).

- om:

  \<[`tidy-select`](https://tidyselect.r-lib.org/reference/language.html)\>
  Organic matter (percent by weight). Use 1.724 times organic carbon if
  only carbon is known. The equations were fitted for organic matter up
  to 8 percent.

## Value

`.data` with new columns `theta_1500` (wilting point, 1500 kPa),
`theta_33` (field capacity, 33 kPa), `theta_sat` (saturation), `paw`
(plant-available water, `theta_33 - theta_1500`), all in m3/m3,
`air_entry` (kPa), `lambda` (slope of the log tension curve),
`bulk_density` (g/cm3) and `ksat` (mm/h).

## References

Saxton, K. E. and Rawls, W. J. (2006). Soil water characteristic
estimates by texture and organic matter for hydrologic solutions. *Soil
Science Society of America Journal*, 70, 1569-1578.
[doi:10.2136/sssaj2005.0117](https://doi.org/10.2136/sssaj2005.0117)

## See also

Other soil physics:
[`soil_bulk_density()`](https://tidysoilr.in4metrix.dev/reference/soil_bulk_density.md),
[`soil_porosity()`](https://tidysoilr.in4metrix.dev/reference/soil_porosity.md),
[`soil_ptf_bd()`](https://tidysoilr.in4metrix.dev/reference/soil_ptf_bd.md)

Other pedotransfer functions:
[`soil_ptf_bd()`](https://tidysoilr.in4metrix.dev/reference/soil_ptf_bd.md)

## Examples

``` r
df <- data.frame(sand = c(80, 40, 10), clay = c(5, 20, 45), om = c(1, 2.5, 3))
soil_ptf_saxton(df, sand, clay, om)
#>   sand clay  om theta_1500   theta_33 theta_sat        paw  air_entry    lambda
#> 1   80    5 1.0  0.0349708 0.09826001 0.4229037 0.06328921 -0.5836994 0.2706789
#> 2   40   20 2.5  0.1370236 0.27961016 0.4594782 0.14258656  4.1472475 0.1868737
#> 3   10   45 3.0  0.2681464 0.40868972 0.5296246 0.14054332  6.2836443 0.1104152
#>   bulk_density      ksat
#> 1     1.529305 89.542633
#> 2     1.432383 15.475656
#> 3     1.246495  4.310352
```
