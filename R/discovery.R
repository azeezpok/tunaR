#' Discover links on an RFMO public data landing page
#'
#' Link discovery is a first-stage index only. It does not establish that
#' resources are direct data files, public-domain, or redistributable.
#'
#' @param rfmo RFMO code.
#' @param url Optional HTTPS landing-page override.
#' @param quiet Suppress progress message?
#' @return Data frame with RFMO, link text, URL and preliminary resource type.
#' @export
rfmo_catalogue <- function(rfmo, url = NULL, quiet = FALSE) {
  rfmo <- toupper(match.arg(rfmo, c("IOTC", "ICCAT", "WCPFC", "IATTC", "CCSBT")))
  src <- rfmo_sources()
  default <- src$source_page[match(rfmo, src$rfmo)]
  if (is.null(url)) url <- default
  if (!is.character(url) || length(url) != 1L ||
      !grepl("^https://", url, ignore.case = TRUE)) {
    stop("`url` must be one HTTPS URL.", call. = FALSE)
  }
  response <- httr2::request(url) |>
    httr2::req_user_agent("tunaR R package; public data discovery") |>
    httr2::req_timeout(60) |>
    httr2::req_perform()
  httr2::resp_check_status(response)
  page <- httr2::resp_body_html(response)
  nodes <- rvest::html_elements(page, "a[href]")
  labels <- rvest::html_text2(nodes)
  hrefs <- rvest::html_attr(nodes, "href")
  keep <- !is.na(hrefs) & nzchar(trimws(hrefs))
  out <- data.frame(
    rfmo = rfmo,
    title = trimws(labels[keep]),
    url = xml2::url_absolute(hrefs[keep], url),
    stringsAsFactors = FALSE
  )
  out <- out[nzchar(out$title), , drop = FALSE]
  out <- out[!duplicated(out$url), , drop = FALSE]
  out$resource_type <- ifelse(
    grepl("\\\\.(csv|txt|zip|xls|xlsx|pdf|shp|gpkg|json)(\\\\?|$)",
          out$url, ignore.case = TRUE),
    "possible_file", "webpage_or_resource"
  )
  rownames(out) <- NULL
  if (!quiet) message(rfmo, ": found ", nrow(out),
                      " links; inspect each resource and its access conditions.")
  out
}

#' @rdname rfmo_catalogue
#' @export
discover_iotc <- function(quiet = FALSE) rfmo_catalogue("IOTC", quiet = quiet)
#' @rdname rfmo_catalogue
#' @export
discover_iccat <- function(quiet = FALSE) rfmo_catalogue("ICCAT", quiet = quiet)
#' @rdname rfmo_catalogue
#' @export
discover_wcpfc <- function(quiet = FALSE) rfmo_catalogue("WCPFC", quiet = quiet)
#' @rdname rfmo_catalogue
#' @export
discover_iattc <- function(quiet = FALSE) rfmo_catalogue("IATTC", quiet = quiet)
#' @rdname rfmo_catalogue
#' @export
discover_ccsbt <- function(quiet = FALSE) rfmo_catalogue("CCSBT", quiet = quiet)

#' Discover the FAO-FIRMS Global Tuna Atlas landing page
#'
#' @param url HTTPS GTA landing page.
#' @param quiet Suppress progress message?
#' @return Data frame of links visible on the GTA landing page.
#' @export
discover_gta <- function(
  url = "https://www.fao.org/fishery/en/collection/global-tuna-atlas",
  quiet = FALSE
) {
  if (!grepl("^https://", url)) stop("GTA URL must use HTTPS.")
  response <- httr2::request(url) |>
    httr2::req_user_agent("tunaR R package; public data discovery") |>
    httr2::req_timeout(60) |>
    httr2::req_perform()
  httr2::resp_check_status(response)
  page <- httr2::resp_body_html(response)
  nodes <- rvest::html_elements(page, "a[href]")
  labels <- rvest::html_text2(nodes)
  hrefs <- rvest::html_attr(nodes, "href")
  keep <- !is.na(hrefs) & nzchar(trimws(hrefs))
  out <- data.frame(
    rfmo = "GTA", title = trimws(labels[keep]),
    url = xml2::url_absolute(hrefs[keep], url),
    stringsAsFactors = FALSE
  )
  out <- out[nzchar(out$title), , drop = FALSE]
  out <- out[!duplicated(out$url), , drop = FALSE]
  rownames(out) <- NULL
  if (!quiet) message("GTA: found ", nrow(out), " linked resources.")
  out
}
