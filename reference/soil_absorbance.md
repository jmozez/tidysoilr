# Convert reflectance to absorbance

Transforms reflectance (0 to 1) to apparent absorbance \\A =
\log\_{10}(1/R)\\, which is closer to linear in the concentration of
absorbing constituents.

## Usage

``` r
soil_absorbance(.data)
```

## Arguments

- .data:

  A
  [`soil_spectra()`](https://tidysoilr.in4metrix.dev/reference/soil_spectra.md)
  table of reflectance.

## Value

A `<soil_spectra>` of absorbance.

## See also

Other soil spectroscopy:
[`soil_continuum_removal()`](https://tidysoilr.in4metrix.dev/reference/soil_continuum_removal.md),
[`soil_msc()`](https://tidysoilr.in4metrix.dev/reference/soil_msc.md),
[`soil_resample()`](https://tidysoilr.in4metrix.dev/reference/soil_resample.md),
[`soil_savgol()`](https://tidysoilr.in4metrix.dev/reference/soil_savgol.md),
[`soil_snv()`](https://tidysoilr.in4metrix.dev/reference/soil_snv.md)

## Examples

``` r
spec <- soil_spectra(soil_nir, dplyr::starts_with("nm_"))
soil_absorbance(spec)
#> # A <soil_spectra>: 120 × 112
#> # Spectra:          105 bands, 400 to 2480 (absorbance)
#> # Preprocessing:    absorbance
#>    sample profile depth    lon   lat  clay    oc nm_400 nm_420 nm_440 nm_460
#>    <chr>  <chr>   <chr>  <dbl> <dbl> <dbl> <dbl>  <dbl>  <dbl>  <dbl>  <dbl>
#>  1 N001   P01     0-15    149. -4.62  29.9  12    0.877  0.863  0.840  0.824
#>  2 N002   P01     15-30   149. -4.62  26.7  23.6  0.928  0.910  0.898  0.883
#>  3 N003   P01     30-60   149. -4.62  38.9  16.4  0.918  0.894  0.874  0.858
#>  4 N004   P01     60-100  149. -4.62  44.2  17.6  0.856  0.826  0.814  0.804
#>  5 N005   P02     0-15    149. -5.96  25.2   6.9  0.841  0.815  0.790  0.770
#>  6 N006   P02     15-30   149. -5.96  32.9  20.2  0.935  0.914  0.915  0.876
#>  7 N007   P02     30-60   149. -5.96  33.1  11    0.840  0.829  0.796  0.784
#>  8 N008   P02     60-100  149. -5.96  20.5   5.5  0.769  0.751  0.722  0.708
#>  9 N009   P03     0-15    149. -6.51  35.3  21.8  0.971  0.929  0.915  0.901
#> 10 N010   P03     15-30   149. -6.51  60.4  15.1  0.825  0.808  0.777  0.775
#> # ℹ 110 more rows
#> # ℹ 101 more variables: nm_480 <dbl>, nm_500 <dbl>, nm_520 <dbl>, nm_540 <dbl>,
#> #   nm_560 <dbl>, nm_580 <dbl>, nm_600 <dbl>, nm_620 <dbl>, nm_640 <dbl>,
#> #   nm_660 <dbl>, nm_680 <dbl>, nm_700 <dbl>, nm_720 <dbl>, nm_740 <dbl>,
#> #   nm_760 <dbl>, nm_780 <dbl>, nm_800 <dbl>, nm_820 <dbl>, nm_840 <dbl>,
#> #   nm_860 <dbl>, nm_880 <dbl>, nm_900 <dbl>, nm_920 <dbl>, nm_940 <dbl>,
#> #   nm_960 <dbl>, nm_980 <dbl>, nm_1000 <dbl>, nm_1020 <dbl>, nm_1040 <dbl>, …
```
