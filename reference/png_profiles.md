# Soil profiles from Papua New Guinea (WoSIS)

Real laboratory data for 150 layers of 32 soil profiles described in
Papua New Guinea between 1967 and 1983, extracted from the ISRIC World
Soil Information Service (WoSIS). The profiles come from two source
datasets: the ISRIC-WISE harmonised profile database
(`dataset == "WD-WISE"`, 24 profiles, licence CC BY 3.0) and the
USDA-NRCS National Cooperative Soil Survey characterisation database
(`dataset == "US-NCSS"`, 8 profiles, US public domain). Values are the
standardised WoSIS values; profiles without any analytical data are
omitted. Positions of the WISE profiles are uncertain by more than 10
km. See `data-raw/make_data.R` for the download and processing code.

## Usage

``` r
png_profiles
```

## Format

A tibble with 150 rows and 25 columns:

- profile:

  Profile code.

- dataset:

  WoSIS source dataset code.

- licence:

  Licence of the source dataset.

- wosis_id:

  WoSIS profile identifier.

- year:

  Year of description.

- lon, lat:

  Longitude and latitude (decimal degrees, WGS 84).

- wrb_group:

  WRB reference soil group, where classified.

- usda_order:

  USDA Soil Taxonomy order, where classified.

- horizon:

  Horizon designation.

- top, bottom:

  Upper and lower depth of the layer (cm).

- sand, silt, clay:

  Particle-size fractions (percent).

- coarse_frag:

  Coarse fragments (volume percent).

- oc:

  Organic carbon (g/kg).

- total_n:

  Total nitrogen (g/kg).

- bulk_density:

  Fine-earth bulk density, oven dry (g/cm3).

- ph_water, ph_kcl:

  pH in water and in KCl.

- cec:

  Cation exchange capacity at pH 7 (cmol(+)/kg).

- ecec:

  Effective cation exchange capacity (cmol(+)/kg).

- theta_33, theta_1500:

  Volumetric water content at 33 and 1500 kPa (m3/m3).

## Source

ISRIC World Soil Information, WoSIS latest web feature service (see
<https://isric.org/explore/wosis>), accessed 27 November 2026. Cite as:
Batjes, N. H., Calisto, L. and de Sousa, L. M. (2024). Providing
quality-assessed and standardised soil data to support global mapping
and modelling (WoSIS snapshot 2023). *Earth System Science Data*, 16,
4735-4765.
[doi:10.5194/essd-16-4735-2024](https://doi.org/10.5194/essd-16-4735-2024)
. WISE data: Batjes, N. H. (2009). Harmonized soil profile data for
applications at global and continental scales: updates to the WISE
database. *Soil Use and Management*, 25, 124-127.
[doi:10.1111/j.1475-2743.2009.00202.x](https://doi.org/10.1111/j.1475-2743.2009.00202.x)
. NCSS data: Soil Survey Staff, National Cooperative Soil Survey Soil
Characterization Database, USDA Natural Resources Conservation Service.

## See also

Other datasets:
[`soil_hydrometer_lab`](https://tidysoilr.in4metrix.dev/reference/soil_hydrometer_lab.md),
[`soil_nir`](https://tidysoilr.in4metrix.dev/reference/soil_nir.md),
[`soil_quality_trial`](https://tidysoilr.in4metrix.dev/reference/soil_quality_trial.md),
[`soil_retention_lab`](https://tidysoilr.in4metrix.dev/reference/soil_retention_lab.md)

## Examples

``` r
png_profiles
#> # A tibble: 150 × 25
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
soil_profile(png_profiles, profile, top, bottom)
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
```
