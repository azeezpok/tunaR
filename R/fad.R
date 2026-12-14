#' Canonical FAD and tuna fishing-operation categories
#'
#' @return Data frame of canonical codes and definitions.
#' @export
fad_operation_levels <- function() {
  data.frame(
    code = c("DFAD", "AFAD", "FSC", "LOG", "OTH", "UNK"),
    label = c(
      "Drifting fish aggregating device",
      "Anchored fish aggregating device",
      "Free-school fishing",
      "Natural logs or floating objects",
      "Other operation",
      "Unknown, unspecified or ambiguous"
    ),
    stringsAsFactors = FALSE
  )
}

#' Conservatively classify source operation labels
#'
#' Generic `FAD` labels are not assumed to mean drifting or anchored FAD.
#' Supply a reviewed named mapping for RFMO-specific source codes.
#'
#' @param x Character vector of source labels/codes.
#' @param mapping Optional named character vector, source label to canonical
#'   code. Valid target codes are DFAD, AFAD, FSC, LOG, OTH, and UNK.
#' @return Character vector of canonical codes.
#' @export
classify_fad_operation <- function(x, mapping = NULL) {
  if (!is.character(x)) stop("`x` must be a character vector.")
  clean <- toupper(trimws(x))
  out <- rep("UNK", length(clean))
  out[clean %in% c("DFAD", "DRIFTING FAD", "DRIFTING FADS")] <- "DFAD"
  out[clean %in% c("AFAD", "ANCHORED FAD", "ANCHORED FADS")] <- "AFAD"
  out[clean %in% c("FSC", "FREE SCHOOL", "FREE-SCHOOL", "FREE SCHOOL SET")] <- "FSC"
  out[clean %in% c("LOG", "NATURAL LOG", "NATURAL FLOATING OBJECT")] <- "LOG"
  out[clean %in% c("OTH", "OTHER")] <- "OTH"
  if (!is.null(mapping)) {
    if (is.null(names(mapping)) || any(!nzchar(names(mapping)))) {
      stop("`mapping` must be a named character vector.")
    }
    valid <- fad_operation_levels()$code
    if (any(!mapping %in% valid)) stop("Invalid canonical code in `mapping`.")
    idx <- match(clean, toupper(names(mapping)))
    use <- !is.na(idx)
    out[use] <- unname(mapping[idx[use]])
  }
  out[is.na(clean) | !nzchar(clean)] <- "UNK"
  out
}

#' Filter a dataset to selected FAD or fishing-operation categories
#'
#' @param data Data frame with a canonical operation field.
#' @param categories Canonical categories to retain.
#' @param operation_col Column containing canonical codes.
#' @return Filtered data frame.
#' @export
filter_fad_operations <- function(data, categories = c("DFAD", "AFAD"),
                                  operation_col = "fad_operation") {
  if (!is.data.frame(data) || !operation_col %in% names(data)) {
    stop("Supply a data frame containing `", operation_col, "`.")
  }
  valid <- fad_operation_levels()$code
  if (any(!categories %in% valid)) stop("Unknown operation category.")
  data[data[[operation_col]] %in% categories, , drop = FALSE]
}

#' Count records by FAD/free-school operation type
#'
#' This is a record count, not catch or CPUE estimation.
#'
#' @param data Data frame with canonical operation column.
#' @param operation_col Column containing canonical codes.
#' @return Data frame of record counts.
#' @export
compare_fad_free_school <- function(data, operation_col = "fad_operation") {
  if (!is.data.frame(data) || !operation_col %in% names(data)) {
    stop("Supply a data frame containing `", operation_col, "`.")
  }
  lev <- fad_operation_levels()$code
  tab <- table(factor(data[[operation_col]], levels = lev))
  data.frame(fad_operation = names(tab), n_records = as.integer(tab))
}

#' Summarise FAD-related source coverage by RFMO
#'
#' This is an initial source-planning matrix, not confirmation that all
#' listed variables are publicly downloadable for every RFMO.
#'
#' @return Data frame of RFMOs, FAD domains and access caveats.
#' @export
fad_data_availability <- function() {
  data.frame(
    rfmo = c("IOTC", "ICCAT", "WCPFC", "IATTC", "CCSBT"),
    fad_catch_effort = c("Check type-of-school fields and public CE files",
                         "Task 2 operation-mode data for tropical purse seine",
                         "Check public-domain catch-effort and school-type fields",
                         "Check set-type fields in public-domain purse-seine data",
                         "Not established as a comparable public FAD series"),
    deployments_buoys = c("Detailed reporting exists; access varies",
                          "Check applicable FAD data submissions and access rules",
                          "Check data rules and approved access route",
                          "Detailed FAD reporting exists; access varies",
                          "Not established as a public FAD tracking series"),
    anchored_fad = c("Assess dataset/reporting coverage",
                     "Not assumed available as a distinct series",
                     "Assess source-specific reporting",
                     "Assess source-specific reporting",
                     "Not established"),
    access_status = c("Mixed public and controlled",
                      "Mixed public and controlled",
                      "Public-domain and registration-controlled",
                      "Public-domain and controlled",
                      "Check individual data product"),
    stringsAsFactors = FALSE
  )
}
