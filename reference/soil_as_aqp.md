# Convert a soil profile table to an aqp SoilProfileCollection

Hands a
[`soil_profile()`](https://tidysoilr.in4metrix.dev/reference/soil_profile.md)
over to the aqp package (Beaudette et al. 2013) for its profile
sketches, horizon logic and slab summaries. aqp must be installed.

## Usage

``` r
soil_as_aqp(.data)
```

## Arguments

- .data:

  A
  [`soil_profile()`](https://tidysoilr.in4metrix.dev/reference/soil_profile.md).

## Value

An
[`aqp::SoilProfileCollection`](https://ncss-tech.github.io/aqp/reference/SoilProfileCollection-class.html).

## References

Beaudette, D. E., Roudier, P. and O'Geen, A. T. (2013). Algorithms for
quantitative pedology: a toolkit for soil scientists. *Computers and
Geosciences*, 52, 258-268.
[doi:10.1016/j.cageo.2012.10.020](https://doi.org/10.1016/j.cageo.2012.10.020)

## See also

Other soil classes:
[`is_soil_profile()`](https://tidysoilr.in4metrix.dev/reference/is_soil_profile.md),
[`soil_profile()`](https://tidysoilr.in4metrix.dev/reference/soil_profile.md),
[`soil_spectra()`](https://tidysoilr.in4metrix.dev/reference/soil_spectra.md)

## Examples

``` r
if (requireNamespace("aqp", quietly = TRUE)) {
  prof <- soil_profile(png_profiles, profile, top, bottom, horizon = horizon)
  spc <- soil_as_aqp(prof)
  spc
}
#> SoilProfileCollection with 32 profiles and 150 horizons
#> profile ID: profile  |  horizon ID: hzID 
#> Depth range: 25 - 402 cm
#> 
#> ----- Horizons (6 / 150 rows  |  10 / 26 columns) -----
#>  profile hzID top bottom horizon dataset          licence wosis_id year
#>  82P0793    1   0     30      Ap US-NCSS US Public Domain  1052498 1982
#>  82P0793    2  30     70      AC US-NCSS US Public Domain  1052498 1982
#>  82P0793    3  70    104      C1 US-NCSS US Public Domain  1052498 1982
#>  82P0793    4 104    140      C2 US-NCSS US Public Domain  1052498 1982
#>  82P0793    5 140    190      2C US-NCSS US Public Domain  1052498 1982
#>  82P0794    6   0     20      Ap US-NCSS US Public Domain  1052492 1982
#>       lon
#>  145.3667
#>  145.3667
#>  145.3667
#>  145.3667
#>  145.3667
#>  145.3667
#> [... more horizons ...]
#> 
#> ----- Sites (6 / 32 rows  |  1 / 1 columns) -----
#>  profile
#>  82P0793
#>  82P0794
#>  82P0795
#>  82P0796
#>  82P0798
#>  82P0800
#> [... more sites ...]
#> 
#> Spatial Data:
#> [EMPTY]
```
