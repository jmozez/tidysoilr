# Resample spectra to new wavelengths

Linearly interpolates every spectrum to a new set of wavelengths, for
example to align instruments or to thin a 1 nm spectrum to 10 nm.

## Usage

``` r
soil_resample(.data, wavelengths)
```

## Arguments

- .data:

  A
  [`soil_spectra()`](https://tidysoilr.in4metrix.dev/reference/soil_spectra.md)
  table.

- wavelengths:

  New wavelengths, within the measured range.

## Value

A `<soil_spectra>` at the new wavelengths.

## See also

Other soil spectroscopy:
[`soil_absorbance()`](https://tidysoilr.in4metrix.dev/reference/soil_absorbance.md),
[`soil_continuum_removal()`](https://tidysoilr.in4metrix.dev/reference/soil_continuum_removal.md),
[`soil_msc()`](https://tidysoilr.in4metrix.dev/reference/soil_msc.md),
[`soil_savgol()`](https://tidysoilr.in4metrix.dev/reference/soil_savgol.md),
[`soil_snv()`](https://tidysoilr.in4metrix.dev/reference/soil_snv.md)

## Examples

``` r
spec <- soil_spectra(soil_nir, dplyr::starts_with("nm_"))
soil_resample(spec, seq(500, 2400, by = 50))
#> # A <soil_spectra>: 120 × 46
#> # Spectra:          39 bands, 500 to 2400 (reflectance)
#> # Preprocessing:    resample
#>    sample profile depth    lon   lat  clay    oc nm_500 nm_550 nm_600 nm_650
#>    <chr>  <chr>   <chr>  <dbl> <dbl> <dbl> <dbl>  <dbl>  <dbl>  <dbl>  <dbl>
#>  1 N001   P01     0-15    149. -4.62  29.9  12    0.171  0.191  0.210  0.225
#>  2 N002   P01     15-30   149. -4.62  26.7  23.6  0.150  0.168  0.187  0.208
#>  3 N003   P01     30-60   149. -4.62  38.9  16.4  0.163  0.179  0.199  0.216
#>  4 N004   P01     60-100  149. -4.62  44.2  17.6  0.188  0.205  0.227  0.248
#>  5 N005   P02     0-15    149. -5.96  25.2   6.9  0.190  0.207  0.226  0.243
#>  6 N006   P02     15-30   149. -5.96  32.9  20.2  0.146  0.165  0.182  0.202
#>  7 N007   P02     30-60   149. -5.96  33.1  11    0.186  0.208  0.230  0.250
#>  8 N008   P02     60-100  149. -5.96  20.5   5.5  0.221  0.241  0.264  0.281
#>  9 N009   P03     0-15    149. -6.51  35.3  21.8  0.141  0.160  0.177  0.195
#> 10 N010   P03     15-30   149. -6.51  60.4  15.1  0.190  0.214  0.235  0.258
#> # ℹ 110 more rows
#> # ℹ 35 more variables: nm_700 <dbl>, nm_750 <dbl>, nm_800 <dbl>, nm_850 <dbl>,
#> #   nm_900 <dbl>, nm_950 <dbl>, nm_1000 <dbl>, nm_1050 <dbl>, nm_1100 <dbl>,
#> #   nm_1150 <dbl>, nm_1200 <dbl>, nm_1250 <dbl>, nm_1300 <dbl>, nm_1350 <dbl>,
#> #   nm_1400 <dbl>, nm_1450 <dbl>, nm_1500 <dbl>, nm_1550 <dbl>, nm_1600 <dbl>,
#> #   nm_1650 <dbl>, nm_1700 <dbl>, nm_1750 <dbl>, nm_1800 <dbl>, nm_1850 <dbl>,
#> #   nm_1900 <dbl>, nm_1950 <dbl>, nm_2000 <dbl>, nm_2050 <dbl>, …
```
