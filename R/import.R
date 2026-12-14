#' Import common tabular formats downloaded from an RFMO
#'
#' @param path Local file path.
#' @param sheet Excel sheet name or number.
#' @param ... Additional arguments passed to the reader.
#' @return Imported data frame or tibble.
#' @export
read_rfmo_data <- function(path, sheet = 1, ...) {
  if (!file.exists(path)) stop("File does not exist: ", path, call. = FALSE)
  ext <- tolower(tools::file_ext(path))
  if (ext == "csv") return(readr::read_csv(path, show_col_types = FALSE, ...))
  if (ext == "tsv") return(readr::read_tsv(path, show_col_types = FALSE, ...))
  if (ext == "txt") return(readr::read_table(path, show_col_types = FALSE, ...))
  if (ext %in% c("xls", "xlsx")) {
    if (!requireNamespace("readxl", quietly = TRUE)) {
      stop("Install 'readxl' to import Excel files.", call. = FALSE)
    }
    return(readxl::read_excel(path, sheet = sheet, ...))
  }
  if (ext %in% c("rds")) return(readRDS(path))
  if (ext %in% c("rdata", "rda")) {
    e <- new.env(parent = emptyenv())
    loaded <- load(path, envir = e)
    return(mget(loaded, envir = e))
  }
  stop("Unsupported file extension: .", ext, call. = FALSE)
}
