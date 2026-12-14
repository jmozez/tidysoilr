# tidysoilr: tidy tools for soil analysis

tidysoilr brings everyday soil laboratory and profile calculations into
the tidyverse and tidymodels. Functions are grouped by topic:

## Details

- **Classes**:
  [`soil_profile()`](https://tidysoilr.in4metrix.dev/reference/soil_profile.md),
  [`soil_spectra()`](https://tidysoilr.in4metrix.dev/reference/soil_spectra.md)
  and the `<soil_retention>` tibble returned by
  [`soil_vg_fit()`](https://tidysoilr.in4metrix.dev/reference/soil_vg_fit.md).

- **Profiles**:
  [`soil_profile_check()`](https://tidysoilr.in4metrix.dev/reference/soil_profile_check.md),
  [`soil_slice()`](https://tidysoilr.in4metrix.dev/reference/soil_slice.md),
  [`soil_depth_mean()`](https://tidysoilr.in4metrix.dev/reference/soil_depth_mean.md).

- **Texture**:
  [`soil_texture_class()`](https://tidysoilr.in4metrix.dev/reference/soil_texture_class.md),
  [`soil_texture_polygons()`](https://tidysoilr.in4metrix.dev/reference/soil_texture_polygons.md),
  [`soil_texture_ilr()`](https://tidysoilr.in4metrix.dev/reference/soil_texture_ilr.md),
  [`soil_texture_ilr_inv()`](https://tidysoilr.in4metrix.dev/reference/soil_texture_ilr_inv.md).

- **Particle-size analysis**:
  [`soil_hydrometer()`](https://tidysoilr.in4metrix.dev/reference/soil_hydrometer.md),
  [`soil_pipette()`](https://tidysoilr.in4metrix.dev/reference/soil_pipette.md).

- **Physics and pedotransfer functions**:
  [`soil_bulk_density()`](https://tidysoilr.in4metrix.dev/reference/soil_bulk_density.md),
  [`soil_porosity()`](https://tidysoilr.in4metrix.dev/reference/soil_porosity.md),
  [`soil_ptf_saxton()`](https://tidysoilr.in4metrix.dev/reference/soil_ptf_saxton.md),
  [`soil_ptf_bd()`](https://tidysoilr.in4metrix.dev/reference/soil_ptf_bd.md).

- **Water retention**:
  [`soil_vg_fit()`](https://tidysoilr.in4metrix.dev/reference/soil_vg_fit.md),
  [`soil_vg_theta()`](https://tidysoilr.in4metrix.dev/reference/soil_vg_theta.md),
  [`soil_awc()`](https://tidysoilr.in4metrix.dev/reference/soil_awc.md).

- **Carbon and depth harmonisation**:
  [`soil_spline()`](https://tidysoilr.in4metrix.dev/reference/soil_spline.md),
  [`soil_carbon_stock()`](https://tidysoilr.in4metrix.dev/reference/soil_carbon_stock.md),
  [`soil_carbon_total()`](https://tidysoilr.in4metrix.dev/reference/soil_carbon_total.md).

- **Fertility**:
  [`soil_base_saturation()`](https://tidysoilr.in4metrix.dev/reference/soil_base_saturation.md),
  [`soil_ph_class()`](https://tidysoilr.in4metrix.dev/reference/soil_ph_class.md),
  [`soil_fertility_rating()`](https://tidysoilr.in4metrix.dev/reference/soil_fertility_rating.md),
  [`soil_fertility_thresholds()`](https://tidysoilr.in4metrix.dev/reference/soil_fertility_thresholds.md),
  [`soil_nutrient_index()`](https://tidysoilr.in4metrix.dev/reference/soil_nutrient_index.md).

- **Spectroscopy**:
  [`soil_absorbance()`](https://tidysoilr.in4metrix.dev/reference/soil_absorbance.md),
  [`soil_snv()`](https://tidysoilr.in4metrix.dev/reference/soil_snv.md),
  [`soil_msc()`](https://tidysoilr.in4metrix.dev/reference/soil_msc.md),
  [`soil_savgol()`](https://tidysoilr.in4metrix.dev/reference/soil_savgol.md),
  [`soil_resample()`](https://tidysoilr.in4metrix.dev/reference/soil_resample.md),
  [`soil_continuum_removal()`](https://tidysoilr.in4metrix.dev/reference/soil_continuum_removal.md).

- **Soil quality**:
  [`soil_quality_index()`](https://tidysoilr.in4metrix.dev/reference/soil_quality_index.md),
  [`sqi_more()`](https://tidysoilr.in4metrix.dev/reference/sqi_more.md),
  [`sqi_less()`](https://tidysoilr.in4metrix.dev/reference/sqi_more.md),
  [`sqi_optimum()`](https://tidysoilr.in4metrix.dev/reference/sqi_more.md),
  [`soil_mds()`](https://tidysoilr.in4metrix.dev/reference/soil_mds.md).

- **tidymodels**:
  [`step_soil_snv()`](https://tidysoilr.in4metrix.dev/reference/step_soil_snv.md),
  [`step_soil_savgol()`](https://tidysoilr.in4metrix.dev/reference/step_soil_savgol.md),
  [`step_soil_ilr()`](https://tidysoilr.in4metrix.dev/reference/step_soil_ilr.md),
  [`step_soil_texture()`](https://tidysoilr.in4metrix.dev/reference/step_soil_texture.md),
  [`soil_profile_cv()`](https://tidysoilr.in4metrix.dev/reference/soil_profile_cv.md),
  [`soil_spatial_block_cv()`](https://tidysoilr.in4metrix.dev/reference/soil_spatial_block_cv.md),
  [`soil_kennard_stone()`](https://tidysoilr.in4metrix.dev/reference/soil_kennard_stone.md),
  [`sep()`](https://tidysoilr.in4metrix.dev/reference/sep.md),
  [`texture_adjacent_accuracy()`](https://tidysoilr.in4metrix.dev/reference/texture_adjacent_accuracy.md),
  [`soil_pls()`](https://tidysoilr.in4metrix.dev/reference/soil_pls.md).

- **Plots**:
  [`soil_texture_triangle()`](https://tidysoilr.in4metrix.dev/reference/soil_texture_triangle.md)
  and
  [`autoplot()`](https://ggplot2.tidyverse.org/reference/autoplot.html)
  methods.

All calculations are written in base R and the recommended packages, so
no compiled spatial or chemometric libraries are needed.

## See also

Useful links:

- <https://tidysoilr.in4metrix.dev/>

- <https://github.com/jmozez/tidysoilr>

- Report bugs at <https://github.com/jmozez/tidysoilr/issues>

## Author

**Maintainer**: Jimmy Moses <jimmy.moses@pnguot.ac.pg>
([ORCID](https://orcid.org/0000-0003-3342-2384)) \[copyright holder\]

Authors:

- Jimmy Moses <jimmy.moses@pnguot.ac.pg>
  ([ORCID](https://orcid.org/0000-0003-3342-2384)) \[copyright holder\]
