# Particle-size distribution from hydrometer readings

Converts hydrometer (Bouyoucos) readings into percentages of sand, silt
and clay (Gee and Or 2002). A standard ASTM 152H hydrometer reads grams
of soil per litre of suspension. Each reading is corrected with a blank
(dispersant solution at the same temperature) when one is given;
otherwise it is corrected for temperature by `temp_coef` g/L per degree
above 20 degrees C. The reading taken after `40 s` estimates the silt +
clay still in suspension, and the reading after `2 h` estimates the
clay.

## Usage

``` r
soil_hydrometer(
  .data,
  mass,
  reading_silt_clay,
  reading_clay,
  blank_silt_clay = NULL,
  blank_clay = NULL,
  temp_silt_clay = NULL,
  temp_clay = NULL,
  temp_coef = 0.36,
  volume = 1
)
```

## Arguments

- .data:

  A data frame with one row per sample.

- mass:

  \<[`tidy-select`](https://tidyselect.r-lib.org/reference/language.html)\>
  Oven-dry mass of soil (g) dispersed in the 1 L cylinder.

- reading_silt_clay, reading_clay:

  \<[`tidy-select`](https://tidyselect.r-lib.org/reference/language.html)\>
  Hydrometer readings (g/L) for silt + clay (typically at 40 s) and for
  clay (typically at 2 h).

- blank_silt_clay, blank_clay:

  \<[`tidy-select`](https://tidyselect.r-lib.org/reference/language.html)\>
  Optional blank readings (g/L) taken at the same times.

- temp_silt_clay, temp_clay:

  \<[`tidy-select`](https://tidyselect.r-lib.org/reference/language.html)\>
  Optional suspension temperatures (degrees C), used when there is no
  blank.

- temp_coef:

  Temperature correction in g/L per degree C.

- volume:

  Suspension volume in litres.

## Value

`.data` with new columns `sand`, `silt` and `clay` (percent of the
oven-dry mass).

## References

Gee, G. W. and Or, D. (2002). Particle-size analysis. In Dane, J. H. and
Topp, G. C. (eds), *Methods of Soil Analysis, Part 4: Physical Methods*,
255-293. Soil Science Society of America, Madison.
[doi:10.2136/sssabookser5.4.c12](https://doi.org/10.2136/sssabookser5.4.c12)

## See also

Other particle-size analysis:
[`soil_pipette()`](https://tidysoilr.in4metrix.dev/reference/soil_pipette.md)

## Examples

``` r
soil_hydrometer(soil_hydrometer_lab, mass = mass, reading_silt_clay = r_40s,
  reading_clay = r_2h, blank_silt_clay = blank_40s, blank_clay = blank_2h)
#> # A tibble: 24 × 10
#>    sample  mass r_40s  r_2h blank_40s blank_2h temp_c  sand  silt  clay
#>    <chr>  <dbl> <dbl> <dbl>     <dbl>    <dbl>  <dbl> <dbl> <dbl> <dbl>
#>  1 H01       50  14.7  11.8       5.2      5     26.4  81     5.4  13.6
#>  2 H02       50  31.6  11         4.9      4.1   24    46.6  39.6  13.8
#>  3 H03       50  15    11.5       5.1      4.8   27.2  80.2   6.4  13.4
#>  4 H04       50  26    17.6       5        4.2   24.8  58    15.2  26.8
#>  5 H05       50  28.6   8.7       4.7      4.2   27.1  52.2  38.8   9  
#>  6 H06       50  40.2  25.7       5.2      4.8   24.3  30    28.2  41.8
#>  7 H07       50  21    10.4       5.3      4.7   27.9  68.6  20    11.4
#>  8 H08       50  46.2  29.3       5.1      4.5   23.6  17.8  32.6  49.6
#>  9 H09       50  50.7  17.5       5.1      4.2   25.2   8.8  64.6  26.6
#> 10 H10       50  51.4  33.3       5        4.6   23.8   7.2  35.4  57.4
#> # ℹ 14 more rows
```
