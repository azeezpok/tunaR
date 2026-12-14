#' Download a direct public file from an official RFMO domain
#'
#' This function does not authenticate, submit registration forms, bypass
#' access controls, or download confidential material. It only accepts
#' HTTPS URLs on the official source domains listed in `rfmo_sources()`.
#' For GTA, Zenodo is also accepted as a distribution domain.
#'
#' @param url Direct HTTPS file URL.
#' @param rfmo RFMO code or GTA.
#' @param destdir Destination directory; defaults to the tunaR cache.
#' @param filename Optional filename.
#' @param overwrite Replace existing file?
#' @return Local file path, invisibly.
#' @export
download_rfmo <- function(url, rfmo, destdir = NULL,
                           filename = NULL, overwrite = FALSE) {
  rfmo <- toupper(match.arg(rfmo, c("IOTC", "ICCAT", "WCPFC", "IATTC", "CCSBT", "GTA")))
  if (!is.character(url) || length(url) != 1L ||
      !grepl("^https://", url, ignore.case = TRUE)) {
    stop("`url` must be one HTTPS URL.", call. = FALSE)
  }
  host <- tolower(sub("^https://([^/:]+).*$", "\\\\1", url))
  allowed <- list(
    IOTC = c("iotc.org", "fao.org"),
    ICCAT = c("iccat.int"),
    WCPFC = c("wcpfc.int"),
    IATTC = c("iattc.org"),
    CCSBT = c("ccsbt.org"),
    GTA = c("fao.org", "zenodo.org")
  )[[rfmo]]
  valid_host <- any(vapply(allowed, function(domain) {
    identical(host, domain) || endsWith(host, paste0(".", domain))
  }, logical(1)))
  if (!valid_host) {
    stop("URL host is not an approved official domain for ", rfmo, ".",
         call. = FALSE)
  }
  if (is.null(destdir)) destdir <- tunaR_cache(rfmo)
  if (!dir.exists(destdir)) dir.create(destdir, recursive = TRUE, showWarnings = FALSE)
  if (is.null(filename)) filename <- basename(sub("[?#].*$", "", url))
  if (!nzchar(filename) || filename %in% c(".", "..")) {
    stop("Supply a valid filename.", call. = FALSE)
  }
  path <- file.path(destdir, filename)
  if (file.exists(path) && !overwrite) {
    stop("File exists: ", path, ". Use overwrite = TRUE to replace it.",
         call. = FALSE)
  }
  request <- httr2::request(url) |>
    httr2::req_user_agent("tunaR R package; public data download") |>
    httr2::req_timeout(300) |>
    httr2::req_retry(max_tries = 3)
  response <- httr2::req_perform(request, path = path)
  httr2::resp_check_status(response)
  if (!file.exists(path) || file.info(path)$size == 0) {
    unlink(path)
    stop("Server returned an empty or missing file.", call. = FALSE)
  }
  message("Downloaded to ", normalizePath(path))
  invisible(normalizePath(path))
}
