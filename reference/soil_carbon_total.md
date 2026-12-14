# Total stock to a fixed depth

Sums a per-layer stock (for example from
[`soil_carbon_stock()`](https://tidysoilr.in4metrix.dev/reference/soil_carbon_stock.md))
over a fixed depth interval for every profile, prorating layers that
cross the interval limits by thickness. Comparing stocks to a fixed
depth, such as 0 to 30 cm for IPCC reporting, needs this proration.

## Usage

``` r
soil_carbon_total(
  .data,
  stock,
  from = 0,
  to = 30,
  id = NULL,
  top = NULL,
  bottom = NULL
)
```

## Arguments

- .data:

  A
  [`soil_profile()`](https://tidysoilr.in4metrix.dev/reference/soil_profile.md)
  or a data frame of layers.

- stock:

  \<[`tidy-select`](https://tidyselect.r-lib.org/reference/language.html)\>
  Per-layer stock column.

- from, to:

  Limits of the interval (cm).

- id, top, bottom:

  \<[`tidy-select`](https://tidyselect.r-lib.org/reference/language.html)\>
  Profile identifier and depth columns. Taken from a `<soil_profile>`
  when not given.

## Value

A `<soil_carbon>` tibble with one row per profile: the identifier,
`from`, `to`, the total stock (named after `stock`) and `coverage`, the
share of the interval with data (a total with coverage below 1 is an
underestimate).
[autoplot()](https://tidysoilr.in4metrix.dev/reference/autoplot.soil_carbon.md)
draws it and
[`soil_interpret()`](https://tidysoilr.in4metrix.dev/reference/soil_advise.md)
explains it.

## See also

Other soil carbon:
[`soil_carbon_esm()`](https://tidysoilr.in4metrix.dev/reference/soil_carbon_esm.md),
[`soil_carbon_stock()`](https://tidysoilr.in4metrix.dev/reference/soil_carbon_stock.md),
[`soil_spline()`](https://tidysoilr.in4metrix.dev/reference/soil_spline.md)

## Examples

``` r
prof <- soil_profile(png_profiles, profile, top, bottom) |>
  soil_carbon_stock(oc, bulk_density)
stocks <- soil_carbon_total(prof, soc_stock, from = 0, to = 30)
stocks
#> # A <soil_carbon>: 32 × 5
#>    profile  from    to soc_stock coverage
#>    <chr>   <dbl> <dbl>     <dbl>    <dbl>
#>  1 82P0793     0    30     163.       1  
#>  2 82P0794     0    30     133.       1  
#>  3 82P0795     0    30     184.       1  
#>  4 82P0796     0    30      99.5      0.8
#>  5 82P0798     0    30     296.       1  
#>  6 82P0800     0    30     185.       1  
#>  7 82P0802     0    30     272.       1  
#>  8 83P0860     0    30      NA        0  
#>  9 PG0001      0    30      NA        0  
#> 10 PG0002      0    30      NA        0  
#> # ℹ 22 more rows
autoplot(stocks)
```
