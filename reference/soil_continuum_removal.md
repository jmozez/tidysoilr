# Continuum removal

Divides each reflectance spectrum by its continuum, the upper convex
hull, so that absorption features (for example clay minerals near 2200
nm and water near 1400 and 1900 nm) are expressed as band depths
relative to 1 (Clark and Roush 1984).

## Usage

``` r
soil_continuum_removal(.data)
```

## Arguments

- .data:

  A
  [`soil_spectra()`](https://tidysoilr.in4metrix.dev/reference/soil_spectra.md)
  table of reflectance.

## Value

A `<soil_spectra>` with continuum-removed spectra (1 = no absorption).

## References

Clark, R. N. and Roush, T. L. (1984). Reflectance spectroscopy:
quantitative analysis techniques for remote sensing applications.
*Journal of Geophysical Research*, 89, 6329-6340.
[doi:10.1029/JB089iB07p06329](https://doi.org/10.1029/JB089iB07p06329)

## See also

Other soil spectroscopy:
[`soil_absorbance()`](https://tidysoilr.in4metrix.dev/reference/soil_absorbance.md),
[`soil_msc()`](https://tidysoilr.in4metrix.dev/reference/soil_msc.md),
[`soil_resample()`](https://tidysoilr.in4metrix.dev/reference/soil_resample.md),
[`soil_savgol()`](https://tidysoilr.in4metrix.dev/reference/soil_savgol.md),
[`soil_snv()`](https://tidysoilr.in4metrix.dev/reference/soil_snv.md)

## Examples

``` r
spec <- soil_spectra(soil_nir, dplyr::starts_with("nm_"))
soil_continuum_removal(spec)
#> # A <soil_spectra>: 120 × 112
#> # Spectra:          105 bands, 400 to 2480 (preprocessed)
#> # Preprocessing:    continuum removal
#>    sample profile depth    lon   lat  clay    oc nm_400 nm_420 nm_440 nm_460
#>    <chr>  <chr>   <chr>  <dbl> <dbl> <dbl> <dbl>  <dbl>  <dbl>  <dbl>  <dbl>
#>  1 N001   P01     0-15    149. -4.62  29.9  12        1  0.981  0.986  0.974
#>  2 N002   P01     15-30   149. -4.62  26.7  23.6      1  0.981  0.953  0.935
#>  3 N003   P01     30-60   149. -4.62  38.9  16.4      1  1.000  0.997  0.986
#>  4 N004   P01     60-100  149. -4.62  44.2  17.6      1  1      0.978  0.954
#>  5 N005   P02     0-15    149. -5.96  25.2   6.9      1  1      1      1    
#>  6 N006   P02     15-30   149. -5.96  32.9  20.2      1  0.995  0.941  0.980
#>  7 N007   P02     30-60   149. -5.96  33.1  11        1  0.974  1      0.986
#>  8 N008   P02     60-100  149. -5.96  20.5   5.5      1  0.985  1      0.990
#>  9 N009   P03     0-15    149. -6.51  35.3  21.8      1  1      0.977  0.960
#> 10 N010   P03     15-30   149. -6.51  60.4  15.1      1  0.982  1      0.962
#> # ℹ 110 more rows
#> # ℹ 101 more variables: nm_480 <dbl>, nm_500 <dbl>, nm_520 <dbl>, nm_540 <dbl>,
#> #   nm_560 <dbl>, nm_580 <dbl>, nm_600 <dbl>, nm_620 <dbl>, nm_640 <dbl>,
#> #   nm_660 <dbl>, nm_680 <dbl>, nm_700 <dbl>, nm_720 <dbl>, nm_740 <dbl>,
#> #   nm_760 <dbl>, nm_780 <dbl>, nm_800 <dbl>, nm_820 <dbl>, nm_840 <dbl>,
#> #   nm_860 <dbl>, nm_880 <dbl>, nm_900 <dbl>, nm_920 <dbl>, nm_940 <dbl>,
#> #   nm_960 <dbl>, nm_980 <dbl>, nm_1000 <dbl>, nm_1020 <dbl>, nm_1040 <dbl>, …
```
