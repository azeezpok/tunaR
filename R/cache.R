#' Get the tunaR cache directory
#'
#' @param rfmo Optional RFMO or data-domain subdirectory.
#' @return A local directory path, created if necessary.
#' @export
tunaR_cache <- function(rfmo = NULL) {
  base <- tools::R_user_dir("tunaR", which = "data")
  path <- if (is.null(rfmo)) base else file.path(base, rfmo)
  if (!dir.exists(path)) dir.create(path, recursive = TRUE, showWarnings = FALSE)
  path
}
