# Fit van Genuchten water retention curves

Fits the van Genuchten (1980) model with the Mualem restriction \\m =
1 - 1/n\\ to measured water retention data by bounded nonlinear least
squares ([`stats::optim()`](https://rdrr.io/r/stats/optim.html), method
`"L-BFGS-B"`) from several starting values, one curve per group. This is
the base R equivalent of the RETC program, with no compiled
dependencies.

## Usage

``` r
soil_vg_fit(.data, h, theta, .by = NULL, fix_theta_r = NULL)
```

## Arguments

- .data:

  A data frame in long format: one row per measured point.

- h:

  \<[`tidy-select`](https://tidyselect.r-lib.org/reference/language.html)\>
  Matric suction (positive; cm of water is conventional and gives
  `alpha` in 1/cm).

- theta:

  \<[`tidy-select`](https://tidyselect.r-lib.org/reference/language.html)\>
  Volumetric water content (m3/m3).

- .by:

  \<[`tidy-select`](https://tidyselect.r-lib.org/reference/language.html)\>
  Columns that identify each curve (for example sample identifier).
  Groups of a grouped data frame are used when `.by` is not given.

- fix_theta_r:

  Optional fixed residual water content (for example 0) for curves with
  few dry-end points.

## Value

A `<soil_retention>` tibble with one row per curve: the group columns,
`theta_r`, `theta_s`, `alpha`, `n`, `m`, `n_obs`, `rmse`, `r_squared`
and `converged`. The data are kept for
[`augment()`](https://generics.r-lib.org/reference/augment.html),
[`predict()`](https://rdrr.io/r/stats/predict.html) and
[`autoplot()`](https://ggplot2.tidyverse.org/reference/autoplot.html).

## References

van Genuchten, M. Th. (1980). A closed-form equation for predicting the
hydraulic conductivity of unsaturated soils. *Soil Science Society of
America Journal*, 44, 892-898.
[doi:10.2136/sssaj1980.03615995004400050002x](https://doi.org/10.2136/sssaj1980.03615995004400050002x)

## See also

Other water retention:
[`predict.soil_retention()`](https://tidysoilr.in4metrix.dev/reference/predict.soil_retention.md),
[`soil_awc()`](https://tidysoilr.in4metrix.dev/reference/soil_awc.md),
[`soil_infiltration_fit()`](https://tidysoilr.in4metrix.dev/reference/soil_infiltration_fit.md),
[`soil_vg_conductivity()`](https://tidysoilr.in4metrix.dev/reference/soil_vg_conductivity.md),
[`soil_vg_theta()`](https://tidysoilr.in4metrix.dev/reference/soil_vg_theta.md)

## Examples

``` r
fits <- soil_vg_fit(soil_retention_lab, h = h_cm, theta = theta, .by = sample)
fits
#> # A <soil_retention>: 12 × 10
#> # Model:              van Genuchten (m = 1 - 1/n)
#>    sample theta_r theta_s   alpha     n      m n_obs    rmse r_squared converged
#>    <chr>    <dbl>   <dbl>   <dbl> <dbl>  <dbl> <int>   <dbl>     <dbl> <lgl>    
#>  1 S01     0.03     0.433 0.174    2.23 0.552      9 0.00730     0.997 TRUE     
#>  2 S02     0.03     0.427 0.162    2.30 0.566      9 0.0117      0.991 TRUE     
#>  3 S03     0.058    0.405 0.115    2.39 0.581      9 0.00600     0.997 TRUE     
#>  4 S04     0.058    0.410 0.121    2.26 0.557      9 0.00352     0.999 TRUE     
#>  5 S05     0.061    0.413 0.0792   1.86 0.462      9 0.00441     0.999 TRUE     
#>  6 S06     0.062    0.419 0.0788   1.86 0.462      9 0.00345     0.999 TRUE     
#>  7 S07     0.0779   0.427 0.0372   1.56 0.359      9 0.00262     1.000 TRUE     
#>  8 S08     0.0776   0.425 0.0374   1.55 0.353      9 0.00509     0.998 TRUE     
#>  9 S09     0.0443   0.453 0.0215   1.35 0.261      9 0.00546     0.998 TRUE     
#> 10 S10     0.0860   0.450 0.0203   1.44 0.307      9 0.00610     0.998 TRUE     
#> 11 S11     0.0775   0.378 0.00788  1.10 0.0899     9 0.00635     0.973 TRUE     
#> 12 S12     0.173    0.382 0.00950  1.14 0.124      9 0.00578     0.975 TRUE     
predict(fits, h = c(100, 330, 15000))
#> # A tibble: 36 × 3
#>    sample  h_cm  .pred
#>    <chr>  <dbl>  <dbl>
#>  1 S01      100 0.0419
#>  2 S01      330 0.0327
#>  3 S01    15000 0.0300
#>  4 S02      100 0.0406
#>  5 S02      330 0.0322
#>  6 S02    15000 0.0300
#>  7 S03      100 0.0697
#>  8 S03      330 0.0602
#>  9 S03    15000 0.0580
#> 10 S04      100 0.0733
#> # ℹ 26 more rows
```
