#' Poisson probabilities up to ~4 standard deviations above the mean
#'
#' Returns the theoretical Poisson probabilities for a given `lambda`,
#' truncated at `lambda + 4 * sqrt(lambda)`. This range captures
#' most of the distribution's mass for practical purposes.
#'
#' @param lambda Numeric scalar. The Poisson mean (and variance).
#'
#' @return A named numeric vector of probabilities. Names are the integer
#'   values (0, 1, 2, ...) and values are the corresponding probabilities
#'   from `stats::dpois()`.
#'
#' @examples
#'
#' # Generate probabilities
#' poisson_probabilities(lambda = 5)
#'
#' # Plot (in base R)
#' probs <- poisson_probabilities(lambda = 5)
#' barplot(probs)
#'
#' @export
poisson_probabilities <- function(lambda){

  # Checks
  if (!is.numeric(lambda))
    stop("lambda must be numeric")

  if (length(lambda) != 1)
    stop("lambda must be length 1")

  if (is.na(lambda))
    stop("lambda must not be NA")

  if (lambda < 0)
    stop("lambda can NOT be negative")

  max_depth <- ceiling(lambda + 4 * sqrt(lambda))
  depth_values <- 0:max_depth
  probabilities <- stats::dpois(depth_values, lambda = lambda)

  names(probabilities) <- depth_values
  return(probabilities)
}

parse_mosdepth_histogram <- function(path){

}
