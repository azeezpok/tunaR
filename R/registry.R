#' Registry of the five tuna RFMOs
#'
#' @return A data frame of RFMO codes, names, regions, and official data pages.
#' @export
list_rfmos <- function() {
  data.frame(
    rfmo = c("IOTC", "ICCAT", "WCPFC", "IATTC", "CCSBT"),
    name = c(
      "Indian Ocean Tuna Commission",
      "International Commission for the Conservation of Atlantic Tunas",
      "Western and Central Pacific Fisheries Commission",
      "Inter-American Tropical Tuna Commission",
      "Commission for the Conservation of Southern Bluefin Tuna"
    ),
    region = c("Indian Ocean", "Atlantic Ocean",
               "Western and Central Pacific Ocean",
               "Eastern Pacific Ocean", "Southern Bluefin Tuna"),
    stringsAsFactors = FALSE
  )
}

#' Official source pages and domains used by tunaR
#'
#' @return A data frame containing source URLs and permitted official domains.
#' @export
rfmo_sources <- function() {
  data.frame(
    rfmo = c("IOTC", "ICCAT", "WCPFC", "IATTC", "CCSBT", "GTA"),
    source_page = c(
      "https://iotc.org/data/datasets",
      "https://www.iccat.int/en/accesingdb.html",
      "https://www.wcpfc.int/public-domain",
      "https://www.iattc.org/en-US/Data/Public-domain",
      "https://www.ccsbt.org/en/content/sbt-data",
      "https://www.fao.org/fishery/en/collection/global-tuna-atlas"
    ),
    domains = c(
      "iotc.org;fao.org",
      "iccat.int",
      "wcpfc.int",
      "iattc.org",
      "ccsbt.org",
      "fao.org;zenodo.org"
    ),
    access_note = c(
      "Public datasets and separately controlled confidential datasets",
      "Public statistical databases; some detailed data are controlled",
      "Some public-domain files require registration and data-use compliance",
      "Public-domain datasets with aggregation and confidentiality rules",
      "Public summary and statistical datasets; check each file's conditions",
      "Harmonised public-domain tuna data products and raw input resources"
    ),
    stringsAsFactors = FALSE
  )
}

#' List scientific data domains targeted by tunaR
#'
#' @return Character vector of planned data domains.
#' @export
list_datasets <- function() {
  c(
    "nominal_catch", "retained_catch", "catch_effort",
    "catch_at_size", "size_frequency", "biological_morphometric",
    "tagging_movement", "fleet_vessel", "stock_assessment",
    "fad_catch", "fad_effort", "fad_deployment_retrieval_loss",
    "fad_buoy_tracking", "fad_acoustic", "fad_design_biodegradability",
    "fad_bycatch_ecosystem", "spatial_reference", "management_measures",
    "socioeconomic", "trade_traceability"
  )
}

#' List FAD data domains targeted by tunaR
#'
#' @return Character vector of FAD-related data domains.
#' @export
list_fad_domains <- function() {
  c(
    "operation_type", "fad_catch", "fad_effort", "fad_deployment",
    "fad_visit", "fad_retrieval", "fad_loss", "fad_buoy_position",
    "fad_buoy_trajectory", "fad_acoustic", "fad_design",
    "fad_material", "fad_biodegradability", "fad_bycatch",
    "fad_management", "fad_density"
  )
}
