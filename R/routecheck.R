#' Summarize a service route
#'
#' @param stops A data frame with one row per stop and a numeric
#'   `minutes` column. Minutes must be finite and zero or greater.
#' @return A `route_summary` object with the stop count, total service
#'   minutes, and average minutes per stop. The average is `NA` when
#'   there are no stops.
#' @examples
#' stops <- data.frame(minutes = c(18, 25, 42, 20, 35))
#' route_summary(stops)
#' @export
route_summary <- function(stops) {
  minutes <- get_minutes(stops)
  average <- NA_real_

  if (length(minutes) > 0) {
    average <- mean(minutes)
  }

  result <- list(
    stop_count = nrow(stops),
    total_minutes = sum(minutes),
    average_minutes = average
  )

  class(result) <- "route_summary"
  result
}

#' Print a route summary
#'
#' @param x A summary created by `route_summary()`.
#' @param ... Extra arguments to `print()`. This method ignores them.
#' @return The original summary, invisibly.
#' @examples
#' result <- route_summary(data.frame(minutes = c(20, 30)))
#' print(result)
#' @export
print.route_summary <- function(x, ...) {
  cat("Stops:", x$stop_count, "\n")
  cat("Total service minutes:", x$total_minutes, "\n")
  cat("Average minutes per stop:", round(x$average_minutes, 1), "\n")
  invisible(x)
}

#' Find longer service stops
#'
#' @param stops A data frame with one row per stop and a numeric
#'   `minutes` column. Minutes must be finite and zero or greater.
#' @param cutoff One finite number of minutes, zero or greater.
#' @return A data frame with the original columns and only the stops
#'   that took more than `cutoff` minutes.
#' @examples
#' stops <- data.frame(
#'   city = c("Galt", "Lodi", "Elk Grove"),
#'   minutes = c(20, 30, 42)
#' )
#' long_stops(stops, cutoff = 30)
#' @export
long_stops <- function(stops, cutoff = 30) {
  minutes <- get_minutes(stops)

  if (!is.numeric(cutoff) || length(cutoff) != 1 ||
      !is.finite(cutoff) || cutoff < 0) {
    stop("Enter one cutoff of zero minutes or more.", call. = FALSE)
  }

  stops[minutes > cutoff, , drop = FALSE]
}

get_minutes <- function(stops) {
  if (!is.data.frame(stops) || !"minutes" %in% names(stops)) {
    stop("Use a data frame with a column named minutes.", call. = FALSE)
  }

  minutes <- stops[["minutes"]]

  if (!is.numeric(minutes) || !is.null(dim(minutes)) ||
      any(!is.finite(minutes)) || any(minutes < 0)) {
    stop("Minutes must be finite numbers that are zero or greater.",
         call. = FALSE)
  }

  minutes
}
