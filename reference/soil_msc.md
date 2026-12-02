# Multiplicative scatter correction

Regresses each spectrum on a reference spectrum (by default the mean
spectrum) and removes the fitted offset and slope (Geladi et al. 1985).
Pass the reference from calibration samples when correcting new samples.

## Usage

``` r
soil_msc(.data, reference = NULL)
```

## Arguments

- .data:

  A
  [`soil_spectra()`](https://tidysoilr.in4metrix.dev/reference/soil_spectra.md)
  table.

- reference:

  Optional reference spectrum (numeric vector with one value per band).
  Defaults to the mean spectrum of `.data`.

## Value

A `<soil_spectra>` with corrected spectra. The reference used is stored
in the attribute `"msc_reference"`.

## References

Geladi, P., MacDougall, D. and Martens, H. (1985). Linearization and
scatter-correction for near-infrared reflectance spectra of meat.
*Applied Spectroscopy*, 39, 491-500.
[doi:10.1366/0003702854248656](https://doi.org/10.1366/0003702854248656)

## See also

Other soil spectroscopy:
[`soil_absorbance()`](https://tidysoilr.in4metrix.dev/reference/soil_absorbance.md),
[`soil_continuum_removal()`](https://tidysoilr.in4metrix.dev/reference/soil_continuum_removal.md),
[`soil_resample()`](https://tidysoilr.in4metrix.dev/reference/soil_resample.md),
[`soil_savgol()`](https://tidysoilr.in4metrix.dev/reference/soil_savgol.md),
[`soil_snv()`](https://tidysoilr.in4metrix.dev/reference/soil_snv.md)

## Examples

``` r
spec <- soil_spectra(soil_nir, dplyr::starts_with("nm_"))
soil_msc(spec)
#> # A <soil_spectra>: 120 × 112
#> # Spectra:          105 bands, 400 to 2480 (preprocessed)
#> # Preprocessing:    msc
#>    sample profile depth    lon   lat  clay    oc nm_400 nm_420 nm_440 nm_460
#>    <chr>  <chr>   <chr>  <dbl> <dbl> <dbl> <dbl>  <dbl>  <dbl>  <dbl>  <dbl>
#>  1 N001   P01     0-15    149. -4.62  29.9  12   0.104   0.112  0.124  0.132
#>  2 N002   P01     15-30   149. -4.62  26.7  23.6 0.118   0.126  0.132  0.139
#>  3 N003   P01     30-60   149. -4.62  38.9  16.4 0.109   0.119  0.129  0.137
#>  4 N004   P01     60-100  149. -4.62  44.2  17.6 0.112   0.124  0.130  0.137
#>  5 N005   P02     0-15    149. -5.96  25.2   6.9 0.0915  0.105  0.118  0.130
#>  6 N006   P02     15-30   149. -5.96  32.9  20.2 0.117   0.126  0.129  0.144
#>  7 N007   P02     30-60   149. -5.96  33.1  11   0.102   0.109  0.125  0.132
#>  8 N008   P02     60-100  149. -5.96  20.5   5.5 0.0916  0.101  0.117  0.126
#>  9 N009   P03     0-15    149. -6.51  35.3  21.8 0.114   0.128  0.135  0.142
#> 10 N010   P03     15-30   149. -6.51  60.4  15.1 0.115   0.123  0.137  0.141
#> # ℹ 110 more rows
#> # ℹ 101 more variables: nm_480 <dbl>, nm_500 <dbl>, nm_520 <dbl>, nm_540 <dbl>,
#> #   nm_560 <dbl>, nm_580 <dbl>, nm_600 <dbl>, nm_620 <dbl>, nm_640 <dbl>,
#> #   nm_660 <dbl>, nm_680 <dbl>, nm_700 <dbl>, nm_720 <dbl>, nm_740 <dbl>,
#> #   nm_760 <dbl>, nm_780 <dbl>, nm_800 <dbl>, nm_820 <dbl>, nm_840 <dbl>,
#> #   nm_860 <dbl>, nm_880 <dbl>, nm_900 <dbl>, nm_920 <dbl>, nm_940 <dbl>,
#> #   nm_960 <dbl>, nm_980 <dbl>, nm_1000 <dbl>, nm_1020 <dbl>, nm_1040 <dbl>, …
```
