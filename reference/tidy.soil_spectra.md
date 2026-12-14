# Tidy a soil spectra table into long format

Tidy a soil spectra table into long format

## Usage

``` r
# S3 method for class 'soil_spectra'
tidy(x, id = NULL, ...)
```

## Arguments

- x:

  A
  [`soil_spectra()`](https://tidysoilr.in4metrix.dev/reference/soil_spectra.md)
  table.

- id:

  \<[`tidy-select`](https://tidyselect.r-lib.org/reference/language.html)\>
  Optional sample identifier column to keep; otherwise the row number is
  used.

- ...:

  Not used.

## Value

A tibble with columns `.row` (or the identifier), `wavelength` and
`value`.

## See also

Other broom methods:
[`glance.soil_profile()`](https://tidysoilr.in4metrix.dev/reference/glance.soil_profile.md),
[`soil_pls_broom`](https://tidysoilr.in4metrix.dev/reference/soil_pls_broom.md),
[`soil_retention_broom`](https://tidysoilr.in4metrix.dev/reference/soil_retention_broom.md)

## Examples

``` r
spec <- soil_spectra(soil_nir, dplyr::starts_with("nm_"))
tidy(spec, id = sample)
#> # A tibble: 12,600 × 3
#>    sample wavelength value
#>    <chr>       <dbl> <dbl>
#>  1 N001          400 0.133
#>  2 N002          400 0.118
#>  3 N003          400 0.121
#>  4 N004          400 0.139
#>  5 N005          400 0.144
#>  6 N006          400 0.116
#>  7 N007          400 0.144
#>  8 N008          400 0.170
#>  9 N009          400 0.107
#> 10 N010          400 0.150
#> # ℹ 12,590 more rows
```
