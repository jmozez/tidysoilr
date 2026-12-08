# Statistical advice and interpretation for soil analysis

`soil_advise()` advises on soil data before the analysis: which method
answers the question, what to check first and the code to run.
`soil_interpret()` explains a result in plain sentences, says what to do
next (and what not to), and how to report it in a paper.

## Usage

``` r
soil_advise(
  x,
  question = c("profile", "texture", "carbon", "retention", "spectra", "quality"),
  ...
)

soil_interpret(x, ...)
```

## Arguments

- x:

  A data frame (to be advised) or a tidysoilr result (to be
  interpreted).

- question:

  What is asked (see above).

- ...:

  Not used.

## Value

A `soil_advice` or a `soil_interpretation` object, printed as sentences,
with the advice in its `sections`.

## Details

With the tidyvisor package installed, `tidyvisor::tidyvisor()` hands
soil data and results to these functions, so the same statistical
advisor covers every package of the family. tidysoilr does not need
tidyvisor.

Questions:

- `"profile"`: are the horizons consistent, and how do properties change
  with depth?

- `"texture"`: texture classes and statistics of sand, silt and clay

- `"carbon"`: soil organic carbon stocks to a fixed depth

- `"retention"`: water retention curves and available water

- `"spectra"`: predicting properties from NIR or MIR spectra

- `"quality"`: a soil quality index from several indicators

## Examples

``` r
prof <- soil_profile(png_profiles,
  id = profile, top = top,
  bottom = bottom, horizon = horizon
)
soil_advise(prof, "carbon")
#> 
#> ── tidyvisor: carbon ───────────────────────────────────────────────────────────
#> 
#> ── What the data show ──
#> 
#> • Rows: 150
#> • Profiles: 32
#> • Depth issues: 2 - gaps or overlaps between horizons: inspect with
#>   soil_profile_check() before splines or stocks
#> • Columns with over 20% missing: wrb_group, usda_order, coarse_frag, total_n,
#>   bulk_density, ph_kcl, ecec, theta_33, theta_1500 - stocks and splines need
#>   complete layers; say how gaps were filled
#> 
#> ── Recommended ──
#> 
#> Measure: Organic carbon, bulk density and coarse fragments for every layer
#> A stock is concentration x bulk density x thickness x (1 - coarse fraction); a
#> missing bulk density is the main source of error.
#> Estimate: Stock per layer, then summed to a fixed depth
#> Compare stocks only to the same depth (for example 0-30 cm, as IPCC), and to
#> equivalent soil mass when land use changes the bulk density.
#> prof |> soil_carbon_stock(oc, bulk_density, coarse = coarse_frag) |> soil_carbon_total(soc_stock, from = 0, to = 30)
#> Fill gaps: Pedotransfer functions for missing bulk density
#> Say which function was used and how many values were predicted.
#> soil_ptf_bd(...)
soil_interpret(prof)
#> 
#> ── tidyvisor: what the results show ────────────────────────────────────────────
#> 
#> ── Profiles ──
#> 
#> • 32 profiles with 150 layers; median depth 142 cm, deepest 402 cm.
#> • 2 depth issues (gaps or overlaps between horizons): see soil_profile_check().
#> 
#> ── What to do next ──
#> 
#> • Fix or document the depth issues before computing depth-weighted means,
#>   splines or stocks.
#> • Harmonise to standard depths with soil_spline() before comparing profiles
#>   sampled at different depths.
#> • Profiles, not layers, are the independent units: summarise or model at the
#>   profile level, or use a model with profile as a random effect.
#> 
#> ── For the paper ──
#> 
#> • Results: describe the profiles (number, depth, classification) before the
#>   properties.
#> • Figure: properties against depth, depth increasing downwards, one line per
#>   profile.
#> • Figure style for journals: one column (about 85 mm); depth increasing
#>   downwards for profiles; units on every axis; text at least 8 pt; vector PDF.
#> • Methods: the source of the profiles, laboratory methods, and how depths were
#>   harmonised, and the software (R 4.6.2, tidysoilr 0.1.0;
#>   citation("tidysoilr")).
```
