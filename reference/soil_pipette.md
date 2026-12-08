# Particle-size distribution from pipette analysis

Computes sand, silt and clay from the pipette method (Gee and Or 2002).
Sand is weighed after wet sieving; silt + clay and clay are estimated
from the oven-dry residue of aliquots pipetted from the sedimentation
cylinder at the times given by Stokes' law. The mass of dispersant in an
aliquot (from a blank) is subtracted from each residue.

## Usage

``` r
soil_pipette(
  .data,
  mass,
  sand_mass,
  residue_silt_clay,
  residue_clay,
  aliquot = 25,
  volume = 1000,
  dispersant = 0,
  normalise = TRUE
)
```

## Arguments

- .data:

  A data frame with one row per sample.

- mass:

  \<[`tidy-select`](https://tidyselect.r-lib.org/reference/language.html)\>
  Oven-dry mass of the sample (g).

- sand_mass:

  \<[`tidy-select`](https://tidyselect.r-lib.org/reference/language.html)\>
  Oven-dry mass of the sand retained on the sieve (g).

- residue_silt_clay, residue_clay:

  \<[`tidy-select`](https://tidyselect.r-lib.org/reference/language.html)\>
  Oven-dry residue (g) of the silt + clay and clay aliquots.

- aliquot:

  Aliquot volume (mL).

- volume:

  Cylinder volume (mL).

- dispersant:

  Mass of dispersant (g) in one aliquot, from a blank.

- normalise:

  Rescale the three fractions to sum to 100? The unscaled total is kept
  in `recovery`.

## Value

`.data` with new columns `sand`, `silt`, `clay` (percent) and `recovery`
(percent of the sample mass accounted for).

## References

Gee, G. W. and Or, D. (2002). Particle-size analysis. In Dane, J. H. and
Topp, G. C. (eds), *Methods of Soil Analysis, Part 4: Physical Methods*,
255-293. Soil Science Society of America, Madison.
[doi:10.2136/sssabookser5.4.c12](https://doi.org/10.2136/sssabookser5.4.c12)

## See also

Other particle-size analysis:
[`soil_hydrometer()`](https://tidysoilr.in4metrix.dev/reference/soil_hydrometer.md)

## Examples

``` r
df <- data.frame(id = 1:2, mass = c(10, 10), sand = c(4.1, 1.2),
  sc = c(0.152, 0.226), cl = c(0.081, 0.142))
soil_pipette(df, mass = mass, sand_mass = sand, residue_silt_clay = sc,
  residue_clay = cl, aliquot = 25, volume = 1000, dispersant = 0.0125)
#>   id mass     sand    sc    cl     silt     clay recovery
#> 1  1   10 42.35537 0.152 0.081 29.33884 28.30579     96.8
#> 2  2   10 12.32033 0.226 0.142 34.49692 53.18275     97.4
```
