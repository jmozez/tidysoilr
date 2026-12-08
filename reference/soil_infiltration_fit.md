# Fit infiltration models to cumulative infiltration

Fits the classical infiltration equations to cumulative infiltration
measured with a ring or disc infiltrometer, by least squares:

## Usage

``` r
soil_infiltration_fit(
  .data,
  time,
  infiltration,
  .by = NULL,
  models = c("philip", "horton", "kostiakov")
)
```

## Arguments

- .data:

  A data frame with one row per reading.

- time, infiltration:

  \<[`tidy-select`](https://tidyselect.r-lib.org/reference/language.html)\>
  Elapsed time and cumulative infiltration (for example minutes and mm,
  or hours and cm).

- .by:

  \<[`tidy-select`](https://tidyselect.r-lib.org/reference/language.html)\>
  Columns identifying each test. Groups of a grouped data frame are used
  when `.by` is not given.

- models:

  Models to fit, any of `"philip"`, `"horton"` and `"kostiakov"`.

## Value

A tibble with one row per test and model: the group columns, `model`,
the parameters (`sorptivity` and `transmissivity` for Philip, `f0`, `fc`
and `k` for Horton, `a` and `b` for Kostiakov; missing where they do not
apply), `steady_rate`, `final_rate`, `n_obs`, `rmse`, `r_squared` and
`aic`.

## Details

- Philip (1957): \\I = S t^{1/2} + A t\\, with sorptivity \\S\\ and the
  transmissivity (gravity) term \\A\\, related to the saturated
  conductivity;

- Horton (1940): \\I = f_c t + (f_0 - f_c)(1 - e^{-k t}) / k\\, with
  initial and final infiltration rates \\f_0\\ and \\f_c\\;

- Kostiakov (1932): \\I = a t^b\\.

The models are compared with the root mean square error and AIC for
least squares. The steady infiltration rate is \\A\\ for Philip and
\\f_c\\ for Horton; the infiltration rate at the last time is given for
all models.

## References

Philip, J. R. (1957). The theory of infiltration: 4. Sorptivity and
algebraic infiltration equations. Soil Science, 84, 257-264.
[doi:10.1097/00010694-195709000-00010](https://doi.org/10.1097/00010694-195709000-00010)

Horton, R. E. (1940). An approach toward a physical interpretation of
infiltration capacity. Soil Science Society of America Proceedings, 5,
399-417.
[doi:10.2136/sssaj1941.036159950005000C0075x](https://doi.org/10.2136/sssaj1941.036159950005000C0075x)

Kostiakov, A. N. (1932). On the dynamics of the coefficient of water
percolation in soils. Transactions of the 6th Commission of the
International Society of Soil Science, Part A, 17-21.

## See also

Other water retention:
[`predict.soil_retention()`](https://tidysoilr.in4metrix.dev/reference/predict.soil_retention.md),
[`soil_awc()`](https://tidysoilr.in4metrix.dev/reference/soil_awc.md),
[`soil_vg_conductivity()`](https://tidysoilr.in4metrix.dev/reference/soil_vg_conductivity.md),
[`soil_vg_fit()`](https://tidysoilr.in4metrix.dev/reference/soil_vg_fit.md),
[`soil_vg_theta()`](https://tidysoilr.in4metrix.dev/reference/soil_vg_theta.md)

## Examples

``` r
# Double-ring readings (minutes, mm) at two sites
rings <- data.frame(
  site = rep(c("garden", "pasture"), each = 9),
  minutes = rep(c(1, 2, 5, 10, 20, 30, 45, 60, 90), 2),
  mm = c(4.1, 6.2, 10.4, 15.6, 23.9, 31.0, 40.6, 49.7, 67.2,
         1.9, 2.8, 4.7, 6.8, 9.9, 12.6, 16.1, 19.4, 25.6)
)
soil_infiltration_fit(rings, minutes, mm, .by = site)
#> # A tibble: 6 × 15
#>   site    model     sorptivity transmissivity     a      b    f0     fc      k
#>   <chr>   <chr>          <dbl>          <dbl> <dbl>  <dbl> <dbl>  <dbl>  <dbl>
#> 1 garden  philip          3.79         0.344  NA    NA     NA    NA     NA    
#> 2 garden  horton         NA           NA      NA    NA      3.11  0.621  0.208
#> 3 garden  kostiakov      NA           NA       3.25  0.670 NA    NA     NA    
#> 4 pasture philip          1.81         0.0918 NA    NA     NA    NA     NA    
#> 5 pasture horton         NA           NA      NA    NA      1.48  0.226  0.223
#> 6 pasture kostiakov      NA           NA       1.63  0.608 NA    NA     NA    
#> # ℹ 6 more variables: steady_rate <dbl>, final_rate <dbl>, n_obs <int>,
#> #   rmse <dbl>, r_squared <dbl>, aic <dbl>
```
