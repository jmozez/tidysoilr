# van Genuchten water retention function

Evaluates the van Genuchten (1980) water retention function
\$\$\theta(h) = \theta_r + \frac{\theta_s - \theta_r}{\[1 + (\alpha
h)^n\]^{1 - 1/n}}\$\$ for every row of `.data`. Each argument can be a
column of `.data` or a single number.

## Usage

``` r
soil_vg_theta(.data, h, theta_r, theta_s, alpha, n, .name = "theta_vg")
```

## Arguments

- .data:

  A data frame.

- h:

  \<[`data-masking`](https://rlang.r-lib.org/reference/args_data_masking.html)\>
  Matric suction (positive, for example in cm of water; `alpha` must use
  the inverse unit).

- theta_r, theta_s:

  \<[`data-masking`](https://rlang.r-lib.org/reference/args_data_masking.html)\>
  Residual and saturated water content (m3/m3).

- alpha, n:

  \<[`data-masking`](https://rlang.r-lib.org/reference/args_data_masking.html)\>
  Shape parameters (`alpha` \> 0, `n` \> 1).

- .name:

  Name of the new column.

## Value

`.data` with a new column of volumetric water content.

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
[`soil_vg_fit()`](https://tidysoilr.in4metrix.dev/reference/soil_vg_fit.md)

## Examples

``` r
df <- data.frame(h = c(0, 10, 100, 330, 1000, 15000))
soil_vg_theta(df, h, theta_r = 0.078, theta_s = 0.43, alpha = 0.036, n = 1.56)
#>       h   theta_vg
#> 1     0 0.43000000
#> 2    10 0.40738894
#> 3   100 0.24213178
#> 4   330 0.16537709
#> 5  1000 0.12525331
#> 6 15000 0.08838469
```
