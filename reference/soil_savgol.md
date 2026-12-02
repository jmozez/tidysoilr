# Savitzky-Golay smoothing and derivatives

Fits a local polynomial of degree `poly` in a moving window of `window`
bands and returns the smoothed spectrum (`deriv = 0`) or its first or
second derivative (Savitzky and Golay 1964). Derivatives remove baseline
offsets (first) and slopes (second) and sharpen overlapping absorption
features. Derivatives are per band, as in `prospectr::savitzkyGolay()`.
The `(window - 1) / 2` bands at each end cannot be computed and are
dropped.

## Usage

``` r
soil_savgol(.data, window = 11, poly = 2, deriv = 0)
```

## Arguments

- .data:

  A
  [`soil_spectra()`](https://tidysoilr.in4metrix.dev/reference/soil_spectra.md)
  table with evenly spaced bands.

- window:

  Window width in bands (odd).

- poly:

  Polynomial degree.

- deriv:

  Derivative order (0, 1 or 2).

## Value

A `<soil_spectra>` with the filtered spectra.

## References

Savitzky, A. and Golay, M. J. E. (1964). Smoothing and differentiation
of data by simplified least squares procedures. *Analytical Chemistry*,
36, 1627-1639.
[doi:10.1021/ac60214a047](https://doi.org/10.1021/ac60214a047)

## See also

Other soil spectroscopy:
[`soil_absorbance()`](https://tidysoilr.in4metrix.dev/reference/soil_absorbance.md),
[`soil_continuum_removal()`](https://tidysoilr.in4metrix.dev/reference/soil_continuum_removal.md),
[`soil_msc()`](https://tidysoilr.in4metrix.dev/reference/soil_msc.md),
[`soil_resample()`](https://tidysoilr.in4metrix.dev/reference/soil_resample.md),
[`soil_snv()`](https://tidysoilr.in4metrix.dev/reference/soil_snv.md)

## Examples

``` r
spec <- soil_spectra(soil_nir, dplyr::starts_with("nm_"))
soil_savgol(spec, window = 11, poly = 2, deriv = 1)
#> # A <soil_spectra>: 120 × 102
#> # Spectra:          95 bands, 500 to 2380 (preprocessed)
#> # Preprocessing:    savgol(w=11,p=2,d=1)
#>    sample profile depth    lon   lat  clay    oc  nm_500  nm_520  nm_540  nm_560
#>    <chr>  <chr>   <chr>  <dbl> <dbl> <dbl> <dbl>   <dbl>   <dbl>   <dbl>   <dbl>
#>  1 N001   P01     0-15    149. -4.62  29.9  12   0.00776 0.00752 0.00718 0.00714
#>  2 N002   P01     15-30   149. -4.62  26.7  23.6 0.00787 0.00776 0.00786 0.00786
#>  3 N003   P01     30-60   149. -4.62  38.9  16.4 0.00786 0.00776 0.00751 0.00743
#>  4 N004   P01     60-100  149. -4.62  44.2  17.6 0.00899 0.00883 0.00881 0.00873
#>  5 N005   P02     0-15    149. -5.96  25.2   6.9 0.00801 0.00783 0.00755 0.00734
#>  6 N006   P02     15-30   149. -5.96  32.9  20.2 0.00711 0.00734 0.00742 0.00731
#>  7 N007   P02     30-60   149. -5.96  33.1  11   0.00852 0.00859 0.00839 0.00849
#>  8 N008   P02     60-100  149. -5.96  20.5   5.5 0.00927 0.00911 0.00880 0.00859
#>  9 N009   P03     0-15    149. -6.51  35.3  21.8 0.00730 0.007   0.00708 0.00734
#> 10 N010   P03     15-30   149. -6.51  60.4  15.1 0.00858 0.00865 0.00870 0.00894
#> # ℹ 110 more rows
#> # ℹ 91 more variables: nm_580 <dbl>, nm_600 <dbl>, nm_620 <dbl>, nm_640 <dbl>,
#> #   nm_660 <dbl>, nm_680 <dbl>, nm_700 <dbl>, nm_720 <dbl>, nm_740 <dbl>,
#> #   nm_760 <dbl>, nm_780 <dbl>, nm_800 <dbl>, nm_820 <dbl>, nm_840 <dbl>,
#> #   nm_860 <dbl>, nm_880 <dbl>, nm_900 <dbl>, nm_920 <dbl>, nm_940 <dbl>,
#> #   nm_960 <dbl>, nm_980 <dbl>, nm_1000 <dbl>, nm_1020 <dbl>, nm_1040 <dbl>,
#> #   nm_1060 <dbl>, nm_1080 <dbl>, nm_1100 <dbl>, nm_1120 <dbl>, …
```
