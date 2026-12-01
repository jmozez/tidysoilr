nir <- as.matrix(soil_nir[grep("^nm_", names(soil_nir))])
lib <- 1:90

test_that("soil_mbl() matches resemble::mbl() with local PLS", {
  skip_if_not_installed("resemble", minimum_version = "3.0.0")
  ours <- soil_mbl(nir[lib, ], soil_nir$clay[lib], nir[-lib, ],
    k = 40, num_comp = 6, pca_comp = 8
  )
  m <- resemble::mbl(nir[lib, ], soil_nir$clay[lib], nir[-lib, ],
    neighbors = resemble::neighbors_k(40),
    diss_method = resemble::diss_pca(ncomp = resemble::ncomp_fixed(8)),
    fit_method = resemble::fit_pls(ncomp = 6),
    control = resemble::mbl_control(
      validation_type = "none", range_prediction_limits = FALSE
    ),
    verbose = FALSE
  )
  expect_equal(ours$.pred, resemble::get_predictions(m)[[1]], tolerance = 1e-8)
})

test_that("soil_mbl() returns predictions with neighbourhood information", {
  p <- soil_mbl(nir[lib, ], soil_nir$clay[lib], nir[-lib, ], k = 40, num_comp = 6)
  expect_equal(nrow(p), 30)
  expect_true(all(c(".pred", "dissimilarity", "y_min", "y_max") %in% names(p)))
  expect_true(all(p$y_min <= p$y_max))
  expect_lt(sqrt(mean((p$.pred - soil_nir$clay[-lib])^2)), 2)
  expect_error(soil_mbl(nir[lib, ], soil_nir$clay[lib], nir[-lib, 1:10]), "same columns")
  expect_error(soil_mbl(nir[lib, ], soil_nir$clay[lib], nir[-lib, ], k = 500), "exceeds")
  expect_error(soil_mbl(nir[lib, ], soil_nir$clay[lib], nir[-lib, ], k = 5, num_comp = 6),
               "smaller")
})
