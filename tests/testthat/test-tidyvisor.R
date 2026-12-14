prof <- soil_profile(png_profiles, id = profile, top = top, bottom = bottom, horizon = horizon)

test_that("soil_advise() recommends an analysis for each question", {
  for (q in c("profile", "texture", "carbon", "retention", "spectra", "quality")) {
    a <- soil_advise(prof, q)
    expect_s3_class(a, "soil_advice")
    expect_gt(nrow(a$advice), 1)
  }
  expect_true(any(grepl("Depth issues", soil_advise(prof)$checks$check)))
  expect_error(soil_advise(1:3), "data frame")
  expect_message(print(soil_advise(prof)), "tidyvisor")
})

test_that("soil_interpret() explains profiles and retention fits", {
  i <- soil_interpret(prof)
  expect_match(i$sections$Profiles[1], "32 profiles with 150 layers")
  fits <- soil_vg_fit(soil_retention_lab, h = h_cm, theta = theta, .by = sample)
  r <- soil_interpret(fits)
  expect_match(r$sections$`Water retention`[1], "van Genuchten curves fitted to")
  expect_error(soil_interpret(1), "cannot explain")
  expect_message(print(i), "what the results show")
})

test_that("soil_interpret() explains carbon stock totals", {
  prof <- soil_profile(png_profiles, profile, top, bottom) |>
    soil_carbon_stock(oc, bulk_density, coarse = coarse_frag)
  tot <- soil_carbon_total(prof, soc_stock, from = 0, to = 30)
  i <- soil_interpret(tot)
  txt <- paste(unlist(i), collapse = " ")
  expect_match(txt, "Organic carbon stocks, 0 to 30 cm")
  expect_match(txt, "Mg C/ha")
  expect_match(txt, "soil_carbon_esm")
  deep <- soil_carbon_total(prof, soc_stock, from = 0, to = 300)
  expect_match(paste(unlist(soil_interpret(deep)), collapse = " "), "stocks are underestimates")
  expect_match(txt, "1 profile covers only part of the interval .* its stock is an underestimate: ")
})
