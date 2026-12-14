# Standard error of prediction (bias-corrected)

The standard error of prediction (SEP) is the standard deviation of the
prediction errors after removing their mean (the bias): \$\$SEP =
\sqrt{\frac{\sum (e_i - \bar e)^2}{n - 1}}, \quad e_i = \hat y_i -
y_i.\$\$ It is reported alongside RMSE and bias in soil spectroscopy,
because \\RMSE^2 \approx SEP^2 + bias^2\\ separates random error from
systematic error (Bellon-Maurel et al. 2010). RPIQ, RPD and Lin's
concordance correlation coefficient are already provided by yardstick as
[`yardstick::rpiq()`](https://yardstick.tidymodels.org/reference/rpiq.html),
[`yardstick::rpd()`](https://yardstick.tidymodels.org/reference/rpd.html)
and
[`yardstick::ccc()`](https://yardstick.tidymodels.org/reference/ccc.html),
and combine with `sep()` in a
[`yardstick::metric_set()`](https://yardstick.tidymodels.org/reference/metric_set.html).

## Usage

``` r
sep(data, ...)

# S3 method for class 'data.frame'
sep(data, truth, estimate, na_rm = TRUE, case_weights = NULL, ...)

sep_vec(truth, estimate, na_rm = TRUE, case_weights = NULL, ...)
```

## Arguments

- data:

  A data frame with the `truth` and `estimate` columns.

- ...:

  Not used.

- truth:

  The column of observed values.

- estimate:

  The column of predicted values.

- na_rm:

  Remove missing values?

- case_weights:

  Optional column of case weights.

## Value

For `sep()`, a tibble with columns `.metric`, `.estimator` and
`.estimate`. For `sep_vec()`, a single number.

## References

Bellon-Maurel, V., Fernandez-Ahumada, E., Palagos, B., Roger, J.-M. and
McBratney, A. (2010). Critical review of chemometric indicators commonly
used for assessing the quality of the prediction of soil attributes by
NIR spectroscopy. *TrAC Trends in Analytical Chemistry*, 29, 1073-1081.
[doi:10.1016/j.trac.2010.05.006](https://doi.org/10.1016/j.trac.2010.05.006)

## See also

Other soil metrics:
[`texture_adjacent_accuracy()`](https://tidysoilr.in4metrix.dev/reference/texture_adjacent_accuracy.md)

## Examples

``` r
df <- data.frame(obs = c(10, 20, 30, 40, 50), pred = c(13, 22, 31, 45, 52))
sep(df, obs, pred)
#> # A tibble: 1 × 3
#>   .metric .estimator .estimate
#>   <chr>   <chr>          <dbl>
#> 1 sep     standard        1.52
sep_vec(df$obs, df$pred)
#> [1] 1.516575

# Combine with yardstick's RPIQ and Lin's CCC
soil_metrics <- yardstick::metric_set(yardstick::rmse, sep, yardstick::rpiq, yardstick::ccc)
soil_metrics(df, obs, pred)
#> # A tibble: 4 × 3
#>   .metric .estimator .estimate
#>   <chr>   <chr>          <dbl>
#> 1 rmse    standard       2.93 
#> 2 sep     standard       1.52 
#> 3 rpiq    standard       6.82 
#> 4 ccc     standard       0.982
```
