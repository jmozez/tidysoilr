# Soil profile (horizon) table

`soil_profile()` marks a data frame of horizons or depth layers as a
`<soil_profile>`: a tibble that remembers which columns hold the profile
identifier and the upper and lower depths of each layer. Rows are sorted
by profile and upper depth. The class survives `dplyr` verbs such as
[`dplyr::filter()`](https://dplyr.tidyverse.org/reference/filter.html)
and
[`dplyr::mutate()`](https://dplyr.tidyverse.org/reference/mutate.html)
as long as the identifier and depth columns are kept; otherwise the
result falls back to a plain tibble. Depth-aware functions such as
[`soil_spline()`](https://tidysoilr.in4metrix.dev/reference/soil_spline.md),
[`soil_carbon_stock()`](https://tidysoilr.in4metrix.dev/reference/soil_carbon_stock.md)
and
[`soil_depth_mean()`](https://tidysoilr.in4metrix.dev/reference/soil_depth_mean.md)
then find the columns automatically.

## Usage

``` r
soil_profile(.data, id, top, bottom, horizon = NULL)
```

## Arguments

- .data:

  A data frame with one row per horizon or layer.

- id:

  \<[`tidy-select`](https://tidyselect.r-lib.org/reference/language.html)\>
  Profile identifier column.

- top, bottom:

  \<[`tidy-select`](https://tidyselect.r-lib.org/reference/language.html)\>
  Upper and lower depth columns, in centimetres by convention (positive
  downwards).

- horizon:

  \<[`tidy-select`](https://tidyselect.r-lib.org/reference/language.html)\>
  Optional horizon designation column.

## Value

A `<soil_profile>` tibble.

## See also

[`soil_profile_check()`](https://tidysoilr.in4metrix.dev/reference/soil_profile_check.md)
to find gaps and overlaps.

Other soil classes:
[`is_soil_profile()`](https://tidysoilr.in4metrix.dev/reference/is_soil_profile.md),
[`soil_as_aqp()`](https://tidysoilr.in4metrix.dev/reference/soil_as_aqp.md),
[`soil_spectra()`](https://tidysoilr.in4metrix.dev/reference/soil_spectra.md)

## Examples

``` r
prof <- soil_profile(png_profiles, id = profile, top = top, bottom = bottom,
  horizon = horizon)
prof
#> # A <soil_profile>: 150 × 25
#> # Profiles:         32 (id: profile)
#> # Depths:           0 to 402 (top, bottom)
#>    profile dataset licence       wosis_id  year   lon   lat wrb_group usda_order
#>    <chr>   <chr>   <chr>            <int> <int> <dbl> <dbl> <chr>     <chr>     
#>  1 82P0793 US-NCSS US Public Do…  1052498  1982  145. -6.03 NA        NA        
#>  2 82P0793 US-NCSS US Public Do…  1052498  1982  145. -6.03 NA        NA        
#>  3 82P0793 US-NCSS US Public Do…  1052498  1982  145. -6.03 NA        NA        
#>  4 82P0793 US-NCSS US Public Do…  1052498  1982  145. -6.03 NA        NA        
#>  5 82P0793 US-NCSS US Public Do…  1052498  1982  145. -6.03 NA        NA        
#>  6 82P0794 US-NCSS US Public Do…  1052492  1982  145. -6.03 NA        NA        
#>  7 82P0794 US-NCSS US Public Do…  1052492  1982  145. -6.03 NA        NA        
#>  8 82P0794 US-NCSS US Public Do…  1052492  1982  145. -6.03 NA        NA        
#>  9 82P0794 US-NCSS US Public Do…  1052492  1982  145. -6.03 NA        NA        
#> 10 82P0794 US-NCSS US Public Do…  1052492  1982  145. -6.03 NA        NA        
#> # ℹ 140 more rows
#> # ℹ 16 more variables: horizon <chr>, top <dbl>, bottom <dbl>, sand <dbl>,
#> #   silt <dbl>, clay <dbl>, coarse_frag <dbl>, oc <dbl>, total_n <dbl>,
#> #   bulk_density <dbl>, ph_water <dbl>, ph_kcl <dbl>, cec <dbl>, ecec <dbl>,
#> #   theta_33 <dbl>, theta_1500 <dbl>

# The class survives dplyr verbs that keep the depth columns
dplyr::filter(prof, top < 30)
#> # A <soil_profile>: 59 × 25
#> # Profiles:         32 (id: profile)
#> # Depths:           0 to 72 (top, bottom)
#>    profile dataset licence       wosis_id  year   lon   lat wrb_group usda_order
#>    <chr>   <chr>   <chr>            <int> <int> <dbl> <dbl> <chr>     <chr>     
#>  1 82P0793 US-NCSS US Public Do…  1052498  1982  145. -6.03 NA        NA        
#>  2 82P0794 US-NCSS US Public Do…  1052492  1982  145. -6.03 NA        NA        
#>  3 82P0794 US-NCSS US Public Do…  1052492  1982  145. -6.03 NA        NA        
#>  4 82P0795 US-NCSS US Public Do…  1052491  1982  145. -6.03 NA        NA        
#>  5 82P0796 US-NCSS US Public Do…  1052487  1982  145. -6.03 NA        NA        
#>  6 82P0796 US-NCSS US Public Do…  1052487  1982  145. -6.03 NA        NA        
#>  7 82P0798 US-NCSS US Public Do…  1052488  1982  145. -6.03 NA        NA        
#>  8 82P0800 US-NCSS US Public Do…  1052486  1982  145. -6.03 NA        NA        
#>  9 82P0800 US-NCSS US Public Do…  1052486  1982  145. -6.03 NA        NA        
#> 10 82P0802 US-NCSS US Public Do…  1052489  1982  145. -6.03 NA        NA        
#> # ℹ 49 more rows
#> # ℹ 16 more variables: horizon <chr>, top <dbl>, bottom <dbl>, sand <dbl>,
#> #   silt <dbl>, clay <dbl>, coarse_frag <dbl>, oc <dbl>, total_n <dbl>,
#> #   bulk_density <dbl>, ph_water <dbl>, ph_kcl <dbl>, cec <dbl>, ecec <dbl>,
#> #   theta_33 <dbl>, theta_1500 <dbl>
```
