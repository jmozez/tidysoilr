# Get started with tidysoilr

tidysoilr brings soil profiles, texture, carbon stocks, water retention
and soil spectroscopy into the tidyverse and tidymodels. Profiles are
tibbles that know their depths, so they survive dplyr verbs.

``` r

library(tidysoilr)
library(dplyr)
library(ggplot2)
```

## Papua New Guinea soil profiles

`png_profiles` holds real laboratory data for 32 profiles from Papua New
Guinea, from the ISRIC WoSIS database. Declare the profile and depth
columns once:

``` r

prof <- soil_profile(png_profiles, id = profile, top = top, bottom = bottom,
  horizon = horizon
)
glance(prof)
#> # A tibble: 1 × 5
#>   n_profiles n_layers median_depth max_depth n_issues
#>        <int>    <int>        <dbl>     <dbl>    <int>
#> 1         32      150         142.       402        2
```

Two profiles have gaps or overlaps between horizons. Find them before
computing anything that depends on depth:

``` r

soil_profile_check(prof)
#> # A tibble: 2 × 5
#>   id       top bottom issue  size
#>   <chr>  <dbl>  <dbl> <chr> <dbl>
#> 1 PG0001    15     30 gap      15
#> 2 PG0018    23     45 gap      22
```

## Texture

Sand, silt and clay are proportions of a whole: classify them, and
analyse them as log-ratios.

``` r

prof |>
  soil_texture_class(sand, silt, clay) |>
  count(texture, sort = TRUE)
#> # A tibble: 12 × 2
#>    texture             n
#>    <fct>           <int>
#>  1 clay               90
#>  2 loam                9
#>  3 clay loam           9
#>  4 silt loam           8
#>  5 silty clay loam     7
#>  6 sandy loam          6
#>  7 sandy clay loam     5
#>  8 sand                4
#>  9 silty clay          4
#> 10 NA                  4
#> 11 silt                2
#> 12 sandy clay          2
```

``` r

soil_texture_triangle(png_profiles, sand, silt, clay, colour = wrb_group)
```

![](tidysoilr_files/figure-html/triangle-1.png)

## Organic carbon at standard depths

Equal-area splines harmonise profiles sampled at different depths to the
GlobalSoilMap depths:

``` r

soil_spline(prof, oc, depths = c(0, 5, 15, 30, 60, 100)) |>
  filter(profile == "PG0021")
#> # A <soil_profile>: 5 × 4
#> # Profiles:         1 (id: profile)
#> # Depths:           0 to 100 (top, bottom)
#>   profile   top bottom     oc
#>   <chr>   <dbl>  <dbl>  <dbl>
#> 1 PG0021      0      5 10.2  
#> 2 PG0021      5     15  7.79 
#> 3 PG0021     15     30  3.51 
#> 4 PG0021     30     60  0.787
#> 5 PG0021     60    100  1.01
```

## Carbon stocks to 30 cm

``` r

stocks <- prof |>
  soil_carbon_stock(oc, bulk_density, coarse = coarse_frag) |>
  soil_carbon_total(soc_stock, from = 0, to = 30) |>
  filter(coverage == 1)
summary(stocks$soc_stock)
#>    Min. 1st Qu.  Median    Mean 3rd Qu.    Max. 
#>   133.2   167.7   182.9   204.6   247.8   296.3
```

## Water retention

van Genuchten curves fitted to laboratory retention data, and the
available water in the top 30 cm:

``` r

fits <- soil_vg_fit(soil_retention_lab, h = h_cm, theta = theta, .by = sample)
fits |> soil_awc(thickness = 30) |> select(sample, alpha, n, awc, awc_mm) |> head()
#> # A tibble: 6 × 5
#>   sample  alpha     n     awc awc_mm
#>   <chr>   <dbl> <dbl>   <dbl>  <dbl>
#> 1 S01    0.174   2.23 0.00271  0.813
#> 2 S02    0.162   2.30 0.00223  0.668
#> 3 S03    0.115   2.39 0.00223  0.668
#> 4 S04    0.121   2.26 0.00338  1.01 
#> 5 S05    0.0792  1.86 0.0206   6.19 
#> 6 S06    0.0788  1.86 0.0209   6.26
autoplot(fits)
```

![](tidysoilr_files/figure-html/unnamed-chunk-8-1.png)

## Ask tidyvisor

[`soil_interpret()`](https://tidysoilr.in4metrix.dev/reference/soil_advise.md)
explains a result, says what to check next and how to report it;
[`soil_advise()`](https://tidysoilr.in4metrix.dev/reference/soil_advise.md)
recommends the analysis before it is run. With
[tidyvisor](https://tidyvisor.in4metrix.dev) installed, `tidyvisor()`
calls them for you.

``` r

soil_interpret(prof)
```

## Data

`png_profiles` is real (ISRIC WoSIS; cite Batjes et al. 2024). The other
example data are simulated to show the methods.
