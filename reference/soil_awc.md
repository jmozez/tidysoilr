# Available water capacity from fitted retention curves

Evaluates each fitted curve at field capacity and permanent wilting
point and returns their difference, the available water capacity (AWC).
When a layer `thickness` (cm) is given, the plant-available water held
by the layer is also returned in millimetres.

## Usage

``` r
soil_awc(.data, fc = 330, pwp = 15000, thickness = NULL)
```

## Arguments

- .data:

  A `<soil_retention>` from
  [`soil_vg_fit()`](https://tidysoilr.in4metrix.dev/reference/soil_vg_fit.md).

- fc:

  Suction at field capacity, in the units of the fit (330 cm, about 33
  kPa, by default; use 100 cm for sandy soils).

- pwp:

  Suction at permanent wilting point (15000 cm, about 1500 kPa).

- thickness:

  Optional layer thickness in cm.

## Value

`.data` with `theta_fc`, `theta_pwp`, `awc` (m3/m3) and, with
`thickness`, `awc_mm`.

## See also

Other water retention:
[`predict.soil_retention()`](https://tidysoilr.in4metrix.dev/reference/predict.soil_retention.md),
[`soil_infiltration_fit()`](https://tidysoilr.in4metrix.dev/reference/soil_infiltration_fit.md),
[`soil_vg_conductivity()`](https://tidysoilr.in4metrix.dev/reference/soil_vg_conductivity.md),
[`soil_vg_fit()`](https://tidysoilr.in4metrix.dev/reference/soil_vg_fit.md),
[`soil_vg_theta()`](https://tidysoilr.in4metrix.dev/reference/soil_vg_theta.md)

## Examples

``` r
fits <- soil_vg_fit(soil_retention_lab, h_cm, theta, .by = sample)
soil_awc(fits, thickness = 30)
#> # A <soil_retention>: 12 × 14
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
#> # ℹ 4 more variables: theta_fc <dbl>, theta_pwp <dbl>, awc <dbl>, awc_mm <dbl>
```
