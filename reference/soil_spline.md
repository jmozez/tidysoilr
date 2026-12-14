# Equal-area quadratic splines for depth harmonisation

Harmonises soil profile data measured on irregular horizons to standard
depth intervals (for example the GlobalSoilMap depths 0-5, 5-15, 15-30,
30-60, 60-100 and 100-200 cm) with the mass-preserving equal-area
quadratic spline of Ponce-Hernandez et al. (1986) and Bishop et al.
(1999), as in `ithir::ea_spline()` and `mpspline2::mpspline()`. The
spline minimises \$\$\frac{1}{n}\sum\_{i=1}^{n}(y_i - \bar f_i)^2 +
\lambda \int \[f'(x)\]^2\\dx,\$\$ where \\\bar f_i\\ is the mean of the
spline over horizon \\i\\, so with small `lambda` the horizon means are
reproduced. It is solved here as penalised least squares in a quadratic
B-spline basis with knots at the horizon boundaries
([`splines::splineDesign()`](https://rdrr.io/r/splines/splineDesign.html)).

## Usage

``` r
soil_spline(
  .data,
  ...,
  depths = c(0, 5, 15, 30, 60, 100, 200),
  lambda = 0.1,
  lower = 0,
  upper = Inf,
  id = NULL,
  top = NULL,
  bottom = NULL
)
```

## Arguments

- .data:

  A
  [`soil_profile()`](https://tidysoilr.in4metrix.dev/reference/soil_profile.md)
  or a data frame of layers.

- ...:

  \<[`tidy-select`](https://tidyselect.r-lib.org/reference/language.html)\>
  Numeric property columns to harmonise.

- depths:

  Boundaries of the target intervals (cm), increasing. Use `0:100` for 1
  cm resolution.

- lambda:

  Smoothing parameter; 0.1 is the usual default.

- lower, upper:

  Limits for the predicted values (for example 0 for concentrations, 100
  for percentages).

- id, top, bottom:

  \<[`tidy-select`](https://tidyselect.r-lib.org/reference/language.html)\>
  Profile identifier and depth columns. Taken from a `<soil_profile>`
  when not given.

## Value

A `<soil_profile>` with one row per profile and target interval, with
the identifier, `top`, `bottom` and one column per property. Intervals
that are not fully covered by the measured layers are `NA`.

## References

Bishop, T. F. A., McBratney, A. B. and Laslett, G. M. (1999). Modelling
soil attribute depth functions with equal-area quadratic smoothing
splines. *Geoderma*, 91, 27-45.
[doi:10.1016/S0016-7061(99)00003-8](https://doi.org/10.1016/S0016-7061%2899%2900003-8)

Malone, B. P., McBratney, A. B., Minasny, B. and Laslett, G. M. (2009).
Mapping continuous depth functions of soil carbon storage and available
water capacity. *Geoderma*, 154, 138-152.
[doi:10.1016/j.geoderma.2009.10.007](https://doi.org/10.1016/j.geoderma.2009.10.007)

## See also

Other soil carbon:
[`soil_carbon_esm()`](https://tidysoilr.in4metrix.dev/reference/soil_carbon_esm.md),
[`soil_carbon_stock()`](https://tidysoilr.in4metrix.dev/reference/soil_carbon_stock.md),
[`soil_carbon_total()`](https://tidysoilr.in4metrix.dev/reference/soil_carbon_total.md)

## Examples

``` r
prof <- soil_profile(png_profiles, profile, top, bottom)
soil_spline(prof, oc, clay, depths = c(0, 5, 15, 30, 60, 100))
#> # A <soil_profile>: 160 × 5
#> # Profiles:         32 (id: profile)
#> # Depths:           0 to 100 (top, bottom)
#>    profile   top bottom    oc  clay
#>    <chr>   <dbl>  <dbl> <dbl> <dbl>
#>  1 82P0793     0      5 38.3   46.3
#>  2 82P0793     5     15 36.9   47.2
#>  3 82P0793    15     30 31.2   50.9
#>  4 82P0793    30     60 16.4   59.8
#>  5 82P0793    60    100  8.28  62.7
#>  6 82P0794     0      5 57.0   55.2
#>  7 82P0794     5     15 50.1   58.3
#>  8 82P0794    15     30 24.1   69.4
#>  9 82P0794    30     60  1.07  72.6
#> 10 82P0794    60    100  4.54  74.0
#> # ℹ 150 more rows
```
