#' Attach provenance metadata to an imported dataset
#'
#' @param data Data frame or other R object.
#' @param rfmo Source organisation code.
#' @param dataset Dataset title or identifier.
#' @param source_url Original source URL.
#' @param access_date Date accessed.
#' @param version Dataset version or publication date, if known.
#' @param usage_notes Access, licence, or attribution notes.
#' @return The same object with a `tunaR_provenance` attribute.
#' @export
record_provenance <- function(data, rfmo, dataset, source_url,
                              access_date = Sys.Date(), version = NA_character_,
                              usage_notes = NA_character_) {
  meta <- list(
    rfmo = rfmo,
    dataset = dataset,
    source_url = source_url,
    access_date = as.character(access_date),
    version = version,
    usage_notes = usage_notes
  )
  attr(data, "tunaR_provenance") <- meta
  data
}

#' Basic structural validation for an imported RFMO dataset
#'
#' @param data Data frame to validate.
#' @param required_columns Optional required field names.
#' @return A list with validity flag, missing columns, dimensions and names.
#' @export
validate_rfmo_data <- function(data, required_columns = character()) {
  if (!is.data.frame(data)) stop("`data` must be a data frame.", call. = FALSE)
  missing <- setdiff(required_columns, names(data))
  list(
    valid = length(missing) == 0L && !anyDuplicated(names(data)),
    n_rows = nrow(data),
    n_columns = ncol(data),
    missing_required_columns = missing,
    duplicate_column_names = anyDuplicated(names(data)) > 0L,
    column_names = names(data)
  )
}
