# Hydrometer particle-size readings (simulated)

Simulated ASTM 152H hydrometer readings for 24 samples of 50 g, with
blank readings, for use with
[`soil_hydrometer()`](https://tidysoilr.in4metrix.dev/reference/soil_hydrometer.md).
These are not real measurements.

## Usage

``` r
soil_hydrometer_lab
```

## Format

A tibble with 24 rows and 7 columns:

- sample:

  Sample identifier.

- mass:

  Oven-dry soil mass (g).

- r_40s, r_2h:

  Hydrometer readings at 40 seconds and 2 hours (g/L).

- blank_40s, blank_2h:

  Blank readings at the same times (g/L).

- temp_c:

  Suspension temperature (degrees C).

## Source

Simulated in `data-raw/make_data.R`.

## See also

Other datasets:
[`png_profiles`](https://tidysoilr.in4metrix.dev/reference/png_profiles.md),
[`soil_nir`](https://tidysoilr.in4metrix.dev/reference/soil_nir.md),
[`soil_quality_trial`](https://tidysoilr.in4metrix.dev/reference/soil_quality_trial.md),
[`soil_retention_lab`](https://tidysoilr.in4metrix.dev/reference/soil_retention_lab.md)

## Examples

``` r
soil_hydrometer_lab
#> # A tibble: 24 × 7
#>    sample  mass r_40s  r_2h blank_40s blank_2h temp_c
#>    <chr>  <dbl> <dbl> <dbl>     <dbl>    <dbl>  <dbl>
#>  1 H01       50  14.7  11.8       5.2      5     26.4
#>  2 H02       50  31.6  11         4.9      4.1   24  
#>  3 H03       50  15    11.5       5.1      4.8   27.2
#>  4 H04       50  26    17.6       5        4.2   24.8
#>  5 H05       50  28.6   8.7       4.7      4.2   27.1
#>  6 H06       50  40.2  25.7       5.2      4.8   24.3
#>  7 H07       50  21    10.4       5.3      4.7   27.9
#>  8 H08       50  46.2  29.3       5.1      4.5   23.6
#>  9 H09       50  50.7  17.5       5.1      4.2   25.2
#> 10 H10       50  51.4  33.3       5        4.6   23.8
#> # ℹ 14 more rows
```
