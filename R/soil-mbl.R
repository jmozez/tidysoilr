#' Memory-based learning for soil spectra
#'
#' Predicts a soil property for each new spectrum from a local model fitted
#' to its most similar spectra in a spectral library: the
#' memory-based learning (MBL) approach of Ramirez-Lopez et al. (2013),
#' a standard way to predict from large and diverse soil spectral
#' libraries such as the global library of Shepherd et al. (2022).
#'
#' Similarity is the Mahalanobis distance between principal component
#' scores of the library and the new spectra together, as in the
#' **resemble** package; each prediction is a partial least squares model
#' fitted to the `k` nearest library samples. A small local model follows
#' the local relationship between spectrum and property, which is why MBL
#' usually beats a global model on large libraries.
#'
#' Predictions match `resemble::mbl()` with the same neighbourhood,
#' dissimilarity and number of PLS components in the test suite.
#'
#' @param library_x A matrix or data frame of library spectra (one row per
#'   sample, one numeric column per wavelength).
#' @param library_y Numeric response for the library samples.
#' @param new_x Spectra to predict, with the same columns as `library_x`.
#' @param k Number of nearest neighbours in each local model.
#' @param num_comp Number of PLS components in each local model.
#' @param pca_comp Number of principal components for the dissimilarity.
#' @return A tibble with one row per new spectrum: `.pred`, the mean
#'   dissimilarity of its neighbours (`dissimilarity`, larger means the
#'   spectrum is unlike the library and the prediction is less certain) and
#'   the range of the neighbours' responses (`y_min`, `y_max`).
#' @references
#' Ramirez-Lopez, L., Behrens, T., Schmidt, K., Stevens, A., Dematte, J. A.
#' M. and Scholten, T. (2013). The spectrum-based learner: a new local
#' approach for modeling soil vis-NIR spectra of complex datasets.
#' *Geoderma*, 195-196, 268-279. \doi{10.1016/j.geoderma.2012.12.014}
#'
#' Shepherd, K. D., Ferguson, R., Hoover, D., van Egmond, F., Sanderman, J.
#' and Ge, Y. (2022). A global soil spectral calibration library and
#' estimation service. *Soil Security*, 7, 100061.
#' \doi{10.1016/j.soisec.2022.100061}
#' @family parsnip models
#' @export
#' @examples
#' nir <- as.matrix(soil_nir[grep("^nm_", names(soil_nir))])
#' lib <- 1:90
#' pred <- soil_mbl(nir[lib, ], soil_nir$clay[lib], nir[-lib, ], k = 40,
#'   num_comp = 6)
#' head(pred)
#' sqrt(mean((pred$.pred - soil_nir$clay[-lib])^2))
soil_mbl <- function(library_x, library_y, new_x, k = 100, num_comp = 10,
                     pca_comp = 10) {
  xr <- as.matrix(as.data.frame(library_x))
  xu <- as.matrix(as.data.frame(new_x))
  if (!is.numeric(xr) || !is.numeric(xu)) {
    cli::cli_abort("Spectra must be numeric.")
  }
  if (ncol(xr) != ncol(xu)) {
    cli::cli_abort("{.arg new_x} must have the same columns as {.arg library_x}.")
  }
  if (!is.numeric(library_y) || length(library_y) != nrow(xr)) {
    cli::cli_abort("{.arg library_y} must be numeric with one value per library spectrum.")
  }
  if (anyNA(xr) || anyNA(xu) || anyNA(library_y)) {
    cli::cli_abort("Spectra and response must not contain missing values.")
  }
  check_integerish(k)
  check_integerish(num_comp)
  check_integerish(pca_comp)
  if (k > nrow(xr)) {
    cli::cli_abort("{.arg k} ({k}) exceeds the {nrow(xr)} library spectra.")
  }
  if (num_comp >= k) {
    cli::cli_abort("{.arg num_comp} must be smaller than {.arg k}.")
  }
  # Mahalanobis distance on principal component scores of library and new
  # spectra together (resemble's "pca" dissimilarity)
  all_x <- rbind(xr, xu)
  mu <- colMeans(all_x)
  centred <- sweep(all_x, 2, mu)
  pca_comp <- min(pca_comp, nrow(all_x) - 1, ncol(all_x))
  sv <- svd(centred, nu = 0, nv = pca_comp)
  scores <- centred %*% sv$v
  scores <- sweep(scores, 2, apply(scores, 2, stats::sd), "/")
  sr <- scores[seq_len(nrow(xr)), , drop = FALSE]
  su <- scores[nrow(xr) + seq_len(nrow(xu)), , drop = FALSE]
  d2 <- outer(rowSums(sr^2), rowSums(su^2), "+") - 2 * sr %*% t(su)
  diss <- sqrt(pmax(d2, 0) / pca_comp)
  rows <- lapply(seq_len(nrow(xu)), function(j) {
    nn <- order(diss[, j])[seq_len(k)]
    fit <- soil_pls_fit(xr[nn, , drop = FALSE], library_y[nn],
                        num_comp = num_comp)
    pred <- predict(fit, xu[j, , drop = FALSE], num_comp = min(num_comp, fit$num_comp))
    c(pred, mean(diss[nn, j]), range(library_y[nn]))
  })
  m <- do.call(rbind, rows)
  tibble::tibble(.pred = m[, 1], dissimilarity = m[, 2], y_min = m[, 3],
                 y_max = m[, 4])
}
