# Laboratory water retention curves (simulated)

Simulated water retention measurements for 12 samples, two for each of
six texture classes, generated from the class-average van Genuchten
parameters of Carsel and Parrish (1988) with random measurement error
(standard deviation 0.006 m3/m3). These are not real measurements.

## Usage

``` r
soil_retention_lab
```

## Format

A tibble with 108 rows and 5 columns:

- sample:

  Sample identifier.

- texture:

  USDA texture class used to simulate the curve.

- h_cm:

  Matric suction (cm of water).

- h_kpa:

  Matric suction (kPa).

- theta:

  Volumetric water content (m3/m3).

## Source

Simulated in `data-raw/make_data.R`. Parameters from Carsel, R. F. and
Parrish, R. S. (1988). Developing joint probability distributions of
soil water retention characteristics. *Water Resources Research*, 24,
755-769.
[doi:10.1029/WR024i005p00755](https://doi.org/10.1029/WR024i005p00755)

## See also

Other datasets:
[`png_profiles`](https://tidysoilr.in4metrix.dev/reference/png_profiles.md),
[`soil_hydrometer_lab`](https://tidysoilr.in4metrix.dev/reference/soil_hydrometer_lab.md),
[`soil_nir`](https://tidysoilr.in4metrix.dev/reference/soil_nir.md),
[`soil_quality_trial`](https://tidysoilr.in4metrix.dev/reference/soil_quality_trial.md)

## Examples

``` r
soil_retention_lab
#> # A tibble: 108 × 5
#>    sample texture  h_cm   h_kpa theta
#>    <chr>  <chr>   <dbl>   <dbl> <dbl>
#>  1 S01    sand        0    0    0.433
#>  2 S01    sand       10    0.98 0.208
#>  3 S01    sand       30    2.94 0.078
#>  4 S01    sand       60    5.88 0.055
#>  5 S01    sand      100    9.81 0.045
#>  6 S01    sand      330   32.4  0.03 
#>  7 S01    sand     1000   98.1  0.041
#>  8 S01    sand     3000  294.   0.039
#>  9 S01    sand    15000 1471    0.046
#> 10 S02    sand        0    0    0.427
#> # ℹ 98 more rows
```
