# Changelog

## tidysoilr 0.1.1

- [`soil_carbon_total()`](https://tidysoilr.in4metrix.dev/reference/soil_carbon_total.md)
  now returns a `<soil_carbon>` tibble. It still behaves like a plain
  tibble, and it can now be drawn with the new
  [`autoplot()`](https://ggplot2.tidyverse.org/reference/autoplot.html)
  method (the stock of each profile, largest first, with profiles that
  cover only part of the depth marked as underestimates) and explained
  with
  [`soil_interpret()`](https://tidysoilr.in4metrix.dev/reference/soil_advise.md).

## tidysoilr 0.1.0

- Installation instructions now recommend r-universe binaries, so no
  Rtools, Xcode or compiler is needed, and there is a new Installation
  and troubleshooting article.

- New
  [`soil_carbon_esm()`](https://tidysoilr.in4metrix.dev/reference/soil_carbon_esm.md)
  computes organic carbon stocks on an equivalent soil mass basis
  (Ellert and Bettany 1995; Wendt and Hauser 2013), with linear or
  monotone cubic spline interpolation of cumulative carbon against
  cumulative soil mass (von Haden et al. 2020), as recommended by the
  FAO GSOC-MRV protocol for monitoring carbon change.

- New
  [`soil_vg_conductivity()`](https://tidysoilr.in4metrix.dev/reference/soil_vg_conductivity.md)
  predicts unsaturated hydraulic conductivity from van Genuchten
  parameters with the Mualem (1976) model.

- New
  [`soil_infiltration_fit()`](https://tidysoilr.in4metrix.dev/reference/soil_infiltration_fit.md)
  fits the Philip, Horton and Kostiakov infiltration equations to
  infiltrometer readings and compares them by AIC.

- [`soil_mbl()`](https://tidysoilr.in4metrix.dev/reference/soil_mbl.md):
  memory-based learning for soil spectra (Ramirez-Lopez et al. 2013):
  each new spectrum is predicted by a local PLS model fitted to its
  nearest neighbours in a spectral library, found by Mahalanobis
  distance on principal component scores. Predictions match
  [`resemble::mbl()`](https://l-ramirez-lopez.github.io/resemble/reference/mbl.html).

- `soil_nir` is regenerated with organic carbon darkening the spectra
  multiplicatively. The old simulation subtracted a fixed amount, so the
  visible range of the five samples richest in carbon fell below zero
  and was clipped flat at 0.01 reflectance. Clay, organic carbon,
  profiles and coordinates are unchanged.

- [`soil_advise()`](https://tidysoilr.in4metrix.dev/reference/soil_advise.md)
  and
  [`soil_interpret()`](https://tidysoilr.in4metrix.dev/reference/soil_advise.md)
  advise on and explain soil analyses, for tidyvisor.

- First version. Tidy tools for soil texture, particle-size analysis,
  physics and pedotransfer functions, water retention, equal-area depth
  splines and carbon stocks, fertility, spectroscopy preprocessing and
  soil quality indices, with recipes steps, rsample resampling,
  yardstick metrics, a parsnip PLS model, broom methods and ggplot2
  plots.

- Datasets: `png_profiles` (real WoSIS profiles from Papua New Guinea)
  and four clearly labelled simulated datasets.
