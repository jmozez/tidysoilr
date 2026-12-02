# Soil spectra table

`soil_spectra()` marks the spectral columns of a data frame (one row per
sample, one column per wavelength) as a `<soil_spectra>` tibble that
remembers the wavelengths, the measurement type and the preprocessing
applied so far. The preprocessing functions
[`soil_snv()`](https://tidysoilr.in4metrix.dev/reference/soil_snv.md),
[`soil_savgol()`](https://tidysoilr.in4metrix.dev/reference/soil_savgol.md),
[`soil_msc()`](https://tidysoilr.in4metrix.dev/reference/soil_msc.md),
[`soil_absorbance()`](https://tidysoilr.in4metrix.dev/reference/soil_absorbance.md)
and
[`soil_resample()`](https://tidysoilr.in4metrix.dev/reference/soil_resample.md)
use this metadata, and non-spectral columns (sample identifiers,
laboratory values) are carried along untouched.

## Usage

``` r
soil_spectra(
  .data,
  cols,
  wavelengths = NULL,
  type = c("reflectance", "absorbance", "preprocessed")
)
```

## Arguments

- .data:

  A data frame in wide format.

- cols:

  \<[`tidy-select`](https://tidyselect.r-lib.org/reference/language.html)\>
  The spectral columns, in order of increasing wavelength.

- wavelengths:

  Numeric vector of wavelengths, one per spectral column. By default the
  numbers in the column names are used, so columns named `nm_400`,
  `nm_410` and so on become 400, 410 and so on.

- type:

  Measurement type: `"reflectance"` (0 to 1), `"absorbance"`
  (log10(1/R)) or `"preprocessed"`.

## Value

A `<soil_spectra>` tibble.

## See also

Other soil classes:
[`is_soil_profile()`](https://tidysoilr.in4metrix.dev/reference/is_soil_profile.md),
[`soil_as_aqp()`](https://tidysoilr.in4metrix.dev/reference/soil_as_aqp.md),
[`soil_profile()`](https://tidysoilr.in4metrix.dev/reference/soil_profile.md)

## Examples

``` r
spec <- soil_spectra(soil_nir, dplyr::starts_with("nm_"))
spec
#> # A <soil_spectra>: 120 × 112
#> # Spectra:          105 bands, 400 to 2480 (reflectance)
#> # Preprocessing:    none
#>    sample profile depth    lon   lat  clay    oc nm_400 nm_420 nm_440 nm_460
#>    <chr>  <chr>   <chr>  <dbl> <dbl> <dbl> <dbl>  <dbl>  <dbl>  <dbl>  <dbl>
#>  1 N001   P01     0-15    149. -4.62  29.9  12    0.132  0.139  0.148  0.156
#>  2 N002   P01     15-30   149. -4.62  26.7  23.6  0.109  0.117  0.124  0.132
#>  3 N003   P01     30-60   149. -4.62  38.9  16.4  0.118  0.127  0.136  0.144
#>  4 N004   P01     60-100  149. -4.62  44.2  17.6  0.135  0.148  0.156  0.163
#>  5 N005   P02     0-15    149. -5.96  25.2   6.9  0.145  0.155  0.165  0.175
#>  6 N006   P02     15-30   149. -5.96  32.9  20.2  0.111  0.120  0.122  0.136
#>  7 N007   P02     30-60   149. -5.96  33.1  11    0.144  0.150  0.164  0.170
#>  8 N008   P02     60-100  149. -5.96  20.5   5.5  0.171  0.180  0.193  0.200
#>  9 N009   P03     0-15    149. -6.51  35.3  21.8  0.100  0.114  0.121  0.128
#> 10 N010   P03     15-30   149. -6.51  60.4  15.1  0.148  0.156  0.171  0.174
#> # ℹ 110 more rows
#> # ℹ 101 more variables: nm_480 <dbl>, nm_500 <dbl>, nm_520 <dbl>, nm_540 <dbl>,
#> #   nm_560 <dbl>, nm_580 <dbl>, nm_600 <dbl>, nm_620 <dbl>, nm_640 <dbl>,
#> #   nm_660 <dbl>, nm_680 <dbl>, nm_700 <dbl>, nm_720 <dbl>, nm_740 <dbl>,
#> #   nm_760 <dbl>, nm_780 <dbl>, nm_800 <dbl>, nm_820 <dbl>, nm_840 <dbl>,
#> #   nm_860 <dbl>, nm_880 <dbl>, nm_900 <dbl>, nm_920 <dbl>, nm_940 <dbl>,
#> #   nm_960 <dbl>, nm_980 <dbl>, nm_1000 <dbl>, nm_1020 <dbl>, nm_1040 <dbl>, …
```
