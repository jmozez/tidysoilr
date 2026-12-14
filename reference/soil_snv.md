# Standard normal variate

Centres and scales each spectrum by its own mean and standard deviation
(Barnes et al. 1989), removing multiplicative scatter and baseline
effects from particle size and surface roughness.

## Usage

``` r
soil_snv(.data)
```

## Arguments

- .data:

  A
  [`soil_spectra()`](https://tidysoilr.in4metrix.dev/reference/soil_spectra.md)
  table.

## Value

A `<soil_spectra>` with corrected spectra.

## References

Barnes, R. J., Dhanoa, M. S. and Lister, S. J. (1989). Standard normal
variate transformation and de-trending of near-infrared diffuse
reflectance spectra. *Applied Spectroscopy*, 43, 772-777.
[doi:10.1366/0003702894202201](https://doi.org/10.1366/0003702894202201)

## See also

Other soil spectroscopy:
[`soil_absorbance()`](https://tidysoilr.in4metrix.dev/reference/soil_absorbance.md),
[`soil_continuum_removal()`](https://tidysoilr.in4metrix.dev/reference/soil_continuum_removal.md),
[`soil_msc()`](https://tidysoilr.in4metrix.dev/reference/soil_msc.md),
[`soil_resample()`](https://tidysoilr.in4metrix.dev/reference/soil_resample.md),
[`soil_savgol()`](https://tidysoilr.in4metrix.dev/reference/soil_savgol.md)

## Examples

``` r
spec <- soil_spectra(soil_nir, dplyr::starts_with("nm_"))
soil_snv(spec)
#> # A <soil_spectra>: 120 × 112
#> # Spectra:          105 bands, 400 to 2480 (preprocessed)
#> # Preprocessing:    snv
#>    sample profile depth    lon   lat  clay    oc nm_400 nm_420 nm_440 nm_460
#>    <chr>  <chr>   <chr>  <dbl> <dbl> <dbl> <dbl>  <dbl>  <dbl>  <dbl>  <dbl>
#>  1 N001   P01     0-15    149. -4.62  29.9  12    -2.25  -2.20  -2.13  -2.08
#>  2 N002   P01     15-30   149. -4.62  26.7  23.6  -2.01  -1.98  -1.95  -1.92
#>  3 N003   P01     30-60   149. -4.62  38.9  16.4  -2.16  -2.10  -2.04  -2.00
#>  4 N004   P01     60-100  149. -4.62  44.2  17.6  -2.13  -2.05  -2.02  -1.99
#>  5 N005   P02     0-15    149. -5.96  25.2   6.9  -2.45  -2.35  -2.25  -2.16
#>  6 N006   P02     15-30   149. -5.96  32.9  20.2  -2.05  -2.00  -2.01  -1.91
#>  7 N007   P02     30-60   149. -5.96  33.1  11    -2.28  -2.25  -2.14  -2.09
#>  8 N008   P02     60-100  149. -5.96  20.5   5.5  -2.47  -2.40  -2.28  -2.22
#>  9 N009   P03     0-15    149. -6.51  35.3  21.8  -2.07  -1.98  -1.94  -1.91
#> 10 N010   P03     15-30   149. -6.51  60.4  15.1  -2.11  -2.06  -1.97  -1.96
#> # ℹ 110 more rows
#> # ℹ 101 more variables: nm_480 <dbl>, nm_500 <dbl>, nm_520 <dbl>, nm_540 <dbl>,
#> #   nm_560 <dbl>, nm_580 <dbl>, nm_600 <dbl>, nm_620 <dbl>, nm_640 <dbl>,
#> #   nm_660 <dbl>, nm_680 <dbl>, nm_700 <dbl>, nm_720 <dbl>, nm_740 <dbl>,
#> #   nm_760 <dbl>, nm_780 <dbl>, nm_800 <dbl>, nm_820 <dbl>, nm_840 <dbl>,
#> #   nm_860 <dbl>, nm_880 <dbl>, nm_900 <dbl>, nm_920 <dbl>, nm_940 <dbl>,
#> #   nm_960 <dbl>, nm_980 <dbl>, nm_1000 <dbl>, nm_1020 <dbl>, nm_1040 <dbl>, …
```
