# nolint start: line_length_linter. Advice strings read better unbroken.
#' Statistical advice and interpretation for soil analysis
#'
#' `soil_advise()` advises on soil data before the analysis: which method
#' answers the question, what to check first and the code to run.
#' `soil_interpret()` explains a result in plain sentences, says what to do
#' next (and what not to), and how to report it in a paper.
#'
#' With the tidyvisor package installed, `tidyvisor::tidyvisor()` hands soil
#' data and results to these functions, so the same statistical advisor
#' covers every package of the family. tidysoilr does not need tidyvisor.
#'
#' Questions:
#' * `"profile"`: are the horizons consistent, and how do properties change
#'   with depth?
#' * `"texture"`: texture classes and statistics of sand, silt and clay
#' * `"carbon"`: soil organic carbon stocks to a fixed depth
#' * `"retention"`: water retention curves and available water
#' * `"spectra"`: predicting properties from NIR or MIR spectra
#' * `"quality"`: a soil quality index from several indicators
#'
#' @param x A data frame (to be advised) or a tidysoilr result (to be
#'   interpreted).
#' @param question What is asked (see above).
#' @param ... Not used.
#' @return A `soil_advice` or a `soil_interpretation` object, printed as
#'   sentences, with the advice in its `sections`.
#' @examples
#' prof <- soil_profile(png_profiles,
#'   id = profile, top = top,
#'   bottom = bottom, horizon = horizon
#' )
#' soil_advise(prof, "carbon")
#' soil_interpret(prof)
#' @export
soil_advise <- function(x, question = c("profile", "texture", "carbon", "retention", "spectra", "quality"), ...) {
  question <- rlang::arg_match(question)
  if (!is.data.frame(x)) cli::cli_abort("{.arg x} must be a data frame.")
  ck <- new.env()
  ck$rows <- list(soil_check("Rows", nrow(x)))
  add <- function(check, value, meaning = "") ck$rows[[length(ck$rows) + 1]] <- soil_check(check, value, meaning)
  if (inherits(x, "soil_profile")) {
    g <- generics::glance(x)
    add("Profiles", g$n_profiles, if (g$n_profiles < 10) "few profiles: report them individually rather than as a population" else "")
    if (g$n_issues > 0) add("Depth issues", g$n_issues, "gaps or overlaps between horizons: inspect with soil_profile_check() before splines or stocks")
  }
  miss <- vapply(x, function(v) mean(is.na(v)), numeric(1))
  if (any(miss > 0.2)) add("Columns with over 20% missing", paste(names(miss)[miss > 0.2], collapse = ", "), "stocks and splines need complete layers; say how gaps were filled")
  step <- function(s, rec, why, code = "") tibble::tibble(step = s, recommendation = rec, reason = why, code = code)
  adv <- switch(question,
    profile = rbind(
      step("Check", "Gaps and overlaps between horizons", "Depth-weighted means and splines assume contiguous layers.", "soil_profile_check(prof)"),
      step("Harmonise", "Equal-area splines to standard depths", "Profiles sampled at different depths can be compared only at common depths (GlobalSoilMap: 0-5, 5-15, 15-30, 30-60, 60-100, 100-200 cm).", "soil_spline(prof, oc, depths = c(0, 5, 15, 30, 60, 100))")
    ),
    texture = rbind(
      step("Classify", "USDA (or another system) texture class", "", "soil_texture_class(data, sand, silt, clay)"),
      step("Analyse", "Log-ratio (ilr) coordinates, not raw percentages", "Sand, silt and clay sum to 100%: they are compositional, so means, correlations and regressions on raw percentages are biased.", "soil_texture_ilr(data, sand, silt, clay)"),
      step("Display", "Texture triangle", "", "soil_texture_triangle(data, sand, silt, clay)")
    ),
    carbon = rbind(
      step("Measure", "Organic carbon, bulk density and coarse fragments for every layer", "A stock is concentration x bulk density x thickness x (1 - coarse fraction); a missing bulk density is the main source of error.", ""),
      step("Estimate", "Stock per layer, then summed to a fixed depth", "Compare stocks only to the same depth (for example 0-30 cm, as IPCC), and to equivalent soil mass when land use changes the bulk density.", "prof |> soil_carbon_stock(oc, bulk_density, coarse = coarse_frag) |> soil_carbon_total(soc_stock, from = 0, to = 30)"),
      step("Fill gaps", "Pedotransfer functions for missing bulk density", "Say which function was used and how many values were predicted.", "soil_ptf_bd(...)")
    ),
    retention = rbind(
      step("Measure", "At least 6 to 8 pressure heads from saturation to wilting point", "The van Genuchten curve needs points on both sides of the inflection.", ""),
      step("Fit", "van Genuchten model per sample", "Check theta_r and theta_s are not stuck at their bounds.", "fits <- soil_vg_fit(data, h = h_cm, theta = theta, .by = sample)"),
      step("Derive", "Available water capacity between field capacity and wilting point", "State the heads used (often 330 and 15000 cm).", "soil_awc(fits, thickness = 30)")
    ),
    spectra = rbind(
      step("Preprocess", "Scatter correction and smoothing derivatives as recipe steps", "Tune the preprocessing inside the resampling, so the error is honest.", "step_soil_snv(); step_soil_savgol()"),
      step("Validate", "Cross-validation that keeps profiles (or locations) together", "Layers of one profile are similar: random folds overstate accuracy.", "soil_profile_cv(data, id = profile, v = 5)"),
      step("Report", "RMSE, bias, RPIQ and R^2 on held-out profiles", "RPIQ is preferred to RPD for skewed properties.", "")
    ),
    quality = rbind(
      step("Select", "A minimum data set of indicators", "Choose indicators that matter for the soil function, not every variable measured.", "soil_mds(...)"),
      step("Score", "More-is-better, less-is-better or optimum scoring curves", "State the thresholds and their source.", "sqi_more(); sqi_less(); sqi_optimum()"),
      step("Combine", "Weighted additive index", "", "soil_quality_index(data, ..., weights = ...)")
    )
  )
  structure(list(question = question, checks = do.call(rbind, ck$rows), advice = adv), class = "soil_advice")
}

soil_check <- function(check, value, meaning = "") tibble::tibble(check = check, value = as.character(value), meaning = meaning)

#' @export
print.soil_advice <- function(x, ...) {
  cli::cli_h1(paste("tidyvisor:", x$question))
  cli::cli_h2("What the data show")
  for (i in seq_len(nrow(x$checks))) {
    r <- x$checks[i, ]
    note <- if (nzchar(r$meaning)) paste0(" - ", r$meaning) else ""
    cli::cli_bullets(c("*" = gsub("([{}])", "\\1\\1", paste0(r$check, ": ", r$value, note))))
  }
  cli::cli_h2("Recommended")
  for (i in seq_len(nrow(x$advice))) {
    r <- x$advice[i, ]
    cli::cli_text("{.strong {r$step}}: {r$recommendation}")
    if (nzchar(r$reason)) cli::cli_text("  {.emph {r$reason}}")
    if (nzchar(r$code)) cli::cli_code(strsplit(r$code, "\n")[[1]])
  }
  invisible(x)
}

#' @rdname soil_advise
#' @export
soil_interpret <- function(x, ...) UseMethod("soil_interpret")

#' @export
soil_interpret.default <- function(x, ...) {
  cli::cli_abort(c(
    "tidysoilr cannot explain an object of class {.cls {class(x)}}.",
    i = "It explains {.fn soil_profile} tables, {.fn soil_vg_fit} water retention fits and {.fn soil_carbon_total} stocks."
  ))
}

soil_num <- function(x) trimws(formatC(signif(x, 3), digits = 3, format = "fg"))
soil_fig_rules <- "Figure style for journals: one column (about 85 mm); depth increasing downwards for profiles; units on every axis; text at least 8 pt; vector PDF."
soil_methods <- function(what) sprintf("Methods: %s, and the software (R %s, tidysoilr %s; citation(\"tidysoilr\")).", what, paste(R.version$major, R.version$minor, sep = "."), as.character(utils::packageVersion("tidysoilr")))

soil_interp <- function(sections, after = NULL, paper = NULL) {
  sections$`What to do next` <- after
  sections$`For the paper` <- paper
  structure(list(sections = sections), class = "soil_interpretation")
}

#' @export
print.soil_interpretation <- function(x, ...) {
  cli::cli_h1("tidyvisor: what the results show")
  for (s in names(x$sections)) {
    cli::cli_h2(s)
    for (line in x$sections[[s]]) cli::cli_bullets(c("*" = gsub("([{}])", "\\1\\1", line)))
  }
  invisible(x)
}

#' @export
soil_interpret.soil_profile <- function(x, ...) {
  g <- generics::glance(x)
  lines <- c(
    sprintf("%d profiles with %d layers; median depth %s cm, deepest %s cm.", g$n_profiles, g$n_layers, soil_num(g$median_depth), soil_num(g$max_depth)),
    if (g$n_issues > 0) sprintf("%d depth issues (gaps or overlaps between horizons): see soil_profile_check().", g$n_issues) else "The horizons are contiguous: no gaps or overlaps."
  )
  after <- c(
    if (g$n_issues > 0) "Fix or document the depth issues before computing depth-weighted means, splines or stocks.",
    "Harmonise to standard depths with soil_spline() before comparing profiles sampled at different depths.",
    "Profiles, not layers, are the independent units: summarise or model at the profile level, or use a model with profile as a random effect."
  )
  paper <- c(
    "Results: describe the profiles (number, depth, classification) before the properties.",
    "Figure: properties against depth, depth increasing downwards, one line per profile.", soil_fig_rules,
    soil_methods("the source of the profiles, laboratory methods, and how depths were harmonised")
  )
  soil_interp(list(Profiles = lines), Filter(Negate(is.null), after), paper)
}

#' @export
soil_interpret.soil_retention <- function(x, ...) {
  bad <- !x$converged | x$r_squared < 0.95
  lines <- c(
    sprintf("van Genuchten curves fitted to %d samples: median alpha %s per cm, median n %s, median R^2 %s.", nrow(x), soil_num(stats::median(x$alpha)), soil_num(stats::median(x$n)), soil_num(stats::median(x$r_squared))),
    if (any(bad)) sprintf("%d fits are poor (not converged or R^2 below 0.95): %s.", sum(bad), paste(utils::head(x[[1]][bad], 6), collapse = ", ")) else "Every curve fits well (R^2 at least 0.95).",
    if (length(unique(signif(x$theta_r, 3))) == 1) sprintf("theta_r is the same (%s) for every sample: it is probably at a bound, so it is not estimated from the data; say so.", soil_num(x$theta_r[1]))
  )
  after <- c(
    "Compute the available water capacity between field capacity and wilting point: soil_awc(fits, thickness = ...).",
    "Compare soils or treatments on the derived quantities (available water, air capacity) rather than on alpha and n, which are correlated."
  )
  paper <- c(
    "Results: report the van Genuchten parameters with their fit (RMSE, R^2) and the available water capacity for each soil.",
    "Figure: water content against log pressure head with the fitted curves: autoplot(fits)", soil_fig_rules,
    soil_methods("the pressure heads measured, the van Genuchten-Mualem model (m = 1 - 1/n) and the heads for field capacity and wilting point")
  )
  soil_interp(list(`Water retention` = Filter(Negate(is.null), lines)), after, paper)
}
#' @export
soil_interpret.soil_carbon <- function(x, ...) {
  meta <- soil_meta(x)
  v <- x[[meta$stock]]
  ok <- !is.na(v)
  part <- ok & x$coverage < 1
  depth <- sprintf("%s to %s cm", meta$from, meta$to)
  lines <- c(
    if (any(ok)) {
      sprintf(
        "Organic carbon stocks, %s, for %d profiles: mean %s Mg C/ha (median %s, range %s to %s).",
        depth, sum(ok), soil_num(mean(v[ok])), soil_num(stats::median(v[ok])), soil_num(min(v[ok])), soil_num(max(v[ok]))
      )
    } else {
      sprintf("No profile has a stock for %s.", depth)
    },
    if (any(!ok)) sprintf("%d of %d profiles have no stock: a layer in the interval lacks a value the stock needs (organic carbon, bulk density or, if given, coarse fragments).", sum(!ok), length(v)),
    if (any(part)) sprintf(if (sum(part) == 1) "%d profile covers only part of the interval (coverage below 1), so its stock is an underestimate: %s." else "%d profiles cover only part of the interval (coverage below 1), so their stocks are underestimates: %s.", sum(part), paste(utils::head(x[[meta$id]][part], 6), collapse = ", "))
  )
  after <- c(
    if (any(!ok)) "Fill missing bulk density with a pedotransfer function (soil_ptf_bd()) and say how many values were predicted, or report those profiles as missing; do not average only the complete ones without saying so.",
    "To compare land uses or dates, compare stocks at equivalent soil mass (soil_carbon_esm()), because a change in bulk density changes a fixed-depth stock even when the carbon does not change.",
    "Profiles are the independent units: give the spread between profiles (standard deviation or interval), not only the mean."
  )
  paper <- c(
    if (any(ok)) sprintf("Results: 'Soil organic carbon stocks (%s) averaged %s Mg C/ha (range %s to %s, n = %d profiles).'", depth, soil_num(mean(v[ok])), soil_num(min(v[ok])), soil_num(max(v[ok])), sum(ok)),
    "Figure: the stock of each profile, with incomplete ones marked: autoplot(stocks)", soil_fig_rules,
    soil_methods(sprintf("how organic carbon, bulk density and coarse fragments were measured, the depth interval (%s) and how layers crossing it were prorated, and how missing bulk density was handled", depth))
  )
  soil_interp(list(`Carbon stocks` = Filter(Negate(is.null), lines)), after, paper)
}
# nolint end
