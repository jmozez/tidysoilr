# Gallery

Every plot tidysoilr draws, with the code. All are ggplot2 objects.

``` r

library(tidysoilr)
library(ggplot2)
prof <- soil_profile(png_profiles, id = profile, top = top, bottom = bottom, horizon = horizon)
```

## Soil profiles

``` r

autoplot(prof, var = oc)
```

![](gallery_files/figure-html/profile-1.png)

## Texture triangle

``` r

soil_texture_triangle(png_profiles, sand, silt, clay, colour = wrb_group)
```

![](gallery_files/figure-html/triangle-1.png)

## Water retention curves

``` r

autoplot(soil_vg_fit(soil_retention_lab, h = h_cm, theta = theta, .by = sample))
```

![](gallery_files/figure-html/retention-1.png)

## NIR spectra

Raw and preprocessed (standard normal variate) spectra of `soil_nir`:

``` r

spec <- soil_spectra(soil_nir, starts_with("nm_"))
autoplot(spec)
```

![](gallery_files/figure-html/spectra-1.png)

``` r

autoplot(soil_snv(spec))
```

![](gallery_files/figure-html/spectra-2.png)
