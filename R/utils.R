#' Poisson probabilities up to ~4 standard deviations above the mean
#'
#' Returns the theoretical Poisson probabilities for a given `lambda`,
#' truncated at `lambda + 4 * sqrt(lambda)`. This range captures
#' most of the distribution's mass for practical purposes.
#'
#' @param lambda Numeric scalar. The Poisson mean (and variance).
#' @param max_depth calculate probabilities for integers in the range 0:max_depth (integer)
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
poisson_probabilities <- function(lambda, max_depth = ceiling(lambda + 4 * sqrt(lambda))){

  # Checks
  if (!is.numeric(lambda))
    stop("lambda must be numeric")

  if (length(lambda) != 1)
    stop("lambda must be length 1")

  if (is.na(lambda))
    stop("lambda must not be NA")

  if (lambda < 0)
    stop("lambda can NOT be negative")

  depth_values <- 0:max_depth
  probabilities <- stats::dpois(depth_values, lambda = lambda)

  names(probabilities) <- depth_values
  return(probabilities)
}

parse_mosdepth_histogram <- function(path){
  df = utils::read.csv(path, sep = "\t", header = FALSE, col.names = c("name","depth", "prop_genome_covered_at_depth_or_greater"))
  df_total_only <- df[df$name == "total", , drop = FALSE]
  return(df_total_only)
}

calculate_expected_coverage <- function(n_reads, avg_length, genome_size){
  (n_reads * avg_length) / genome_size
}

plot_poisson_probabilities <- function(probs){
  barplot(
    probs,
    xlab = "Depth of Coverage (X)",
    ylab = "Proportion of Genome",
    main = "Breadth of Coverage"
  )
}

expected_proportion_of_bases_with_depth_greater_or_equal_to <- function(depth, average_depth){
  ppois(q=depth, lambda = average_depth, lower.tail = FALSE) +
    dpois(x = depth, lambda = average_depth)
}
