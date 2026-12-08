# Mualem-van Genuchten unsaturated hydraulic conductivity

Predicts the unsaturated hydraulic conductivity from the van Genuchten
retention parameters with the Mualem (1976) pore-size model, as in van
Genuchten (1980), HYDRUS and Rosetta: \$\$K(h) = K_s S_e^{L} \left\[1 -
\left(1 - S_e^{1/m}\right)^m\right\]^2, \quad S_e = \left\[1 + (\alpha
h)^n\right\]^{-m}, \quad m = 1 - 1/n.\$\$ Each argument can be a column
of `.data` or a single number, so the parameters from
[`soil_vg_fit()`](https://tidysoilr.in4metrix.dev/reference/soil_vg_fit.md)
can be joined and used directly.

## Usage

``` r
soil_vg_conductivity(.data, h, ks, alpha, n, l = 0.5, .name = "k_mvg")
```

## Arguments

- .data:

  A data frame.

- h:

  \<[`data-masking`](https://rlang.r-lib.org/reference/args_data_masking.html)\>
  Matric suction (positive, in the inverse unit of `alpha`).

- ks:

  \<[`data-masking`](https://rlang.r-lib.org/reference/args_data_masking.html)\>
  Saturated hydraulic conductivity (any unit; the result has the same
  unit).

- alpha, n:

  \<[`data-masking`](https://rlang.r-lib.org/reference/args_data_masking.html)\>
  van Genuchten shape parameters (`n` \> 1).

- l:

  \<[`data-masking`](https://rlang.r-lib.org/reference/args_data_masking.html)\>
  Pore connectivity (tortuosity) parameter; 0.5 by default (Mualem
  1976).

- .name:

  Name of the new column.

## Value

`.data` with a new column of hydraulic conductivity.

## References

Mualem, Y. (1976). A new model for predicting the hydraulic conductivity
of unsaturated porous media. Water Resources Research, 12, 513-522.
[doi:10.1029/WR012i003p00513](https://doi.org/10.1029/WR012i003p00513)

## See also

Other water retention:
[`predict.soil_retention()`](https://tidysoilr.in4metrix.dev/reference/predict.soil_retention.md),
[`soil_awc()`](https://tidysoilr.in4metrix.dev/reference/soil_awc.md),
[`soil_infiltration_fit()`](https://tidysoilr.in4metrix.dev/reference/soil_infiltration_fit.md),
[`soil_vg_fit()`](https://tidysoilr.in4metrix.dev/reference/soil_vg_fit.md),
[`soil_vg_theta()`](https://tidysoilr.in4metrix.dev/reference/soil_vg_theta.md)

## Examples

``` r
# Loam parameters from Carsel and Parrish (1988), Ks in cm/day
df <- data.frame(h = c(0, 10, 100, 330, 1000, 15000))
soil_vg_conductivity(df, h, ks = 24.96, alpha = 0.036, n = 1.56)
#>       h        k_mvg
#> 1     0 2.496000e+01
#> 2    10 5.377413e+00
#> 3   100 3.392252e-02
#> 4   330 6.903388e-04
#> 5  1000 1.634754e-05
#> 6 15000 1.648907e-09
```
