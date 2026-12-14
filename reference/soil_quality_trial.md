# Soil quality indicators under three land uses (simulated)

Simulated topsoil indicators for 36 plots, 12 each under forest, food
gardens and grassland, for use with
[`soil_quality_index()`](https://tidysoilr.in4metrix.dev/reference/soil_quality_index.md)
and
[`soil_mds()`](https://tidysoilr.in4metrix.dev/reference/soil_mds.md).
These are not real measurements.

## Usage

``` r
soil_quality_trial
```

## Format

A tibble with 36 rows and 9 columns:

- plot:

  Plot identifier.

- land_use:

  Land use (factor).

- oc:

  Organic carbon (g/kg).

- bulk_density:

  Bulk density (g/cm3).

- ph:

  pH in water.

- avail_p:

  Available phosphorus (mg/kg).

- total_n:

  Total nitrogen (percent).

- cec:

  Cation exchange capacity (cmol(+)/kg).

- agg_stability:

  Water-stable aggregates (percent).

## Source

Simulated in `data-raw/make_data.R`.

## See also

Other datasets:
[`png_profiles`](https://tidysoilr.in4metrix.dev/reference/png_profiles.md),
[`soil_hydrometer_lab`](https://tidysoilr.in4metrix.dev/reference/soil_hydrometer_lab.md),
[`soil_nir`](https://tidysoilr.in4metrix.dev/reference/soil_nir.md),
[`soil_retention_lab`](https://tidysoilr.in4metrix.dev/reference/soil_retention_lab.md)

## Examples

``` r
soil_quality_trial
#> # A tibble: 36 × 9
#>    plot  land_use    oc bulk_density    ph avail_p total_n   cec agg_stability
#>    <chr> <fct>    <dbl>        <dbl> <dbl>   <dbl>   <dbl> <dbl>         <dbl>
#>  1 Q01   forest    38.3         1.03  5.66    4.84    0.39  31.1          86.8
#>  2 Q02   forest    54.3         0.98  4.52   13.1     0.46  21.7          82.7
#>  3 Q03   forest    40.4         0.9   6.47   19.3     0.31  33.1          58.5
#>  4 Q04   forest    51.7         0.88  5.39    8.05    0.39  25.8          76.3
#>  5 Q05   forest    40.0         0.9   6.25   16.6     0.59  38.3          84.7
#>  6 Q06   forest    49.2         0.93  5.9     0       0.41  26.8          67.9
#>  7 Q07   forest    28.4         1     6.6     8.6     0.43  23.8          63.7
#>  8 Q08   forest    36.6         0.91  5.47   14.5     0.36  31.0          85.2
#>  9 Q09   forest    37.3         0.99  5.41    9.22    0.39  30.1          85.6
#> 10 Q10   forest    46.6         1.01  6.16   13.5     0.29  17.9          84.7
#> # ℹ 26 more rows
```
