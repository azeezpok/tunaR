#' Import a local dataset through a common tunaR interface
#'
#' These first-stage accessors import a file already downloaded by the user.
#' They do not yet select a dataset or download source-specific RFMO records.
#'
#' @param path Local dataset path.
#' @param ... Additional arguments passed to [read_rfmo_data()].
#' @return Imported dataset.
#' @export
get_catch <- function(path, ...) read_rfmo_data(path, ...)
#' @rdname get_catch
#' @export
get_catch_effort <- function(path, ...) read_rfmo_data(path, ...)
#' @rdname get_catch
#' @export
get_size_frequency <- function(path, ...) read_rfmo_data(path, ...)
#' @rdname get_catch
#' @export
get_biological_data <- function(path, ...) read_rfmo_data(path, ...)
#' @rdname get_catch
#' @export
get_tagging_data <- function(path, ...) read_rfmo_data(path, ...)
#' @rdname get_catch
#' @export
get_fleet_data <- function(path, ...) read_rfmo_data(path, ...)
#' @rdname get_catch
#' @export
get_stock_assessment <- function(path, ...) read_rfmo_data(path, ...)
#' @rdname get_catch
#' @export
get_fad_catch <- function(path, ...) read_rfmo_data(path, ...)
#' @rdname get_catch
#' @export
get_fad_effort <- function(path, ...) read_rfmo_data(path, ...)
#' @rdname get_catch
#' @export
get_fad_deployments <- function(path, ...) read_rfmo_data(path, ...)
#' @rdname get_catch
#' @export
get_fad_buoy_tracks <- function(path, ...) read_rfmo_data(path, ...)
#' @rdname get_catch
#' @export
get_fad_size_frequency <- function(path, ...) read_rfmo_data(path, ...)
#' @rdname get_catch
#' @export
get_fad_biology <- function(path, ...) read_rfmo_data(path, ...)
#' @rdname get_catch
#' @export
get_fad_bycatch <- function(path, ...) read_rfmo_data(path, ...)
#' @rdname get_catch
#' @export
compare_fad_free_school_data <- function(data, ...) {
  compare_fad_free_school(data, ...)
}
