#' Simulate data for Average Treatment Effect (ATE) analysis
#'
#' Generates synthetic data with covariates W, treatment A, and outcome Y
#' for testing ATE estimation methods.
#'
#' @param n_sim Integer, number of observations to simulate
#' @param a1 Numeric, parameter controlling the sine wave amplitude in outcome
#' @param a2 Numeric, parameter controlling the sine wave in treatment probability
#' @param b1 Numeric, coefficient for the treatment effect
#'
#' @return A list containing:
#'   \item{Y}{Numeric vector of outcomes}
#'   \item{A}{Binary vector of treatment assignments}
#'   \item{W}{Data frame with covariate(s)}
#'   \item{X_matrix}{Matrix combining treatment and covariates}
#'   \item{all_df}{Data frame with all variables}
#'
#' @export
simulate_ate_data <- function(n_sim, a1 = 1, a2 = 0.1, b1 = 3) {
  if (!requireNamespace("truncnorm", quietly = TRUE)) {
    stop("Package 'truncnorm' is required. Please install it with: install.packages('truncnorm')")
  }
  
  thresholding <- function(x, min, max) pmin(pmax(x, min), max)
  
  # Generate covariate from truncated normal
  W <- truncnorm::rtruncnorm(n = n_sim, a = -10, b = 10, mean = 0, sd = 4)
  
  # Generate binary treatment with complex propensity
  A <- rbinom(
    n_sim,
    size = 1,
    prob = thresholding(.3 + 0.1 * W * sin(a2 * W), 0.3, 0.7) +
      rnorm(n_sim, mean = 0, sd = 0.05)
  )
  
  # Generate outcome with nonlinear relationship
  Y <- b1 * sin(W * a1) + A + rnorm(n_sim, 0, 1)
  
  # Prepare data structures
  X_matrix_0 <- data.frame(A, W)
  all_df <- data.frame(Y, A, W)
  
  # Append intercept
  Z <- rep(1, n_sim)
  X_matrix <- cbind(Z, X_matrix_0)
  all_df <- cbind(Z, all_df)
  
  return(list(
    Y = Y,
    A = A,
    W = data.frame(W),
    X_matrix = X_matrix,
    all_df = all_df
  ))
}


#' Simulate data for average density estimation
#'
#' Generates synthetic data from a Gaussian mixture distribution
#' for testing density estimation methods.
#'
#' @param n_sim Integer, number of observations to simulate
#' @param n_mode Integer, number of modes in the mixture distribution
#'
#' @return A list containing:
#'   \item{x}{Numeric vector of observed values}
#'   \item{f_d}{Function for the true density}
#'   \item{f_dsquare}{Function for the squared true density}
#'
#' @export
simulate_density_data <- function(n_sim, n_mode = 2) {
  # Create equally spaced modes
  modes <- seq(from = -4, to = 4, length.out = n_mode)
  sigma <- 10 / n_mode / 6
  
  # Sample from mixture
  x <- rnorm(
    n = n_sim,
    mean = sample(x = modes, size = n_sim, replace = TRUE),
    sd = sigma
  )
  
  # Define mixture density function
  dmixture <- function(x, modes, sigma) {
    all_d <- c()
    for (mode_here in modes) {
      all_d <- c(all_d, dnorm(x, mean = mode_here, sd = sigma))
    }
    return(mean(all_d))
  }
  
  # Vectorize for plotting
  f_d <- Vectorize(function(x) dmixture(x = x, modes = modes, sigma = sigma))
  f_dsquare <- Vectorize(function(x) dmixture(x = x, modes = modes, sigma = sigma)^2)
  
  return(list(
    x = x,
    f_d = f_d,
    f_dsquare = f_dsquare
  ))
}


#' Plot Wald interval width as a function of lambda for ATE
#'
#' Creates a complete simulation study showing how Wald interval width
#' changes across different lambda values for ATE estimation.
#'
#' @param n_sim Integer, number of observations (default: 200)
#' @param n_bootstrap Integer, number of bootstrap samples (default: 200)
#' @param lambda_min Numeric, minimum lambda on log10 scale (default: -3)
#' @param lambda_max Numeric, maximum lambda on log10 scale (default: 0)
#' @param n_lambda Integer, number of lambda values to test (default: 10)
#' @param a1 Numeric, simulation parameter (default: 1)
#' @param a2 Numeric, simulation parameter (default: 0.1)
#' @param b1 Numeric, simulation parameter (default: 3)
#' @param family_y Character, family for outcome model (default: "gaussian")
#' @param to_parallel Logical, use parallel processing (default: FALSE)
#' @param Psi_true Numeric, true value of parameter for reference line (default: NULL)
#'
#' @return A list containing:
#'   \item{tuner}{The ateTuneHyperparam object with all results}
#'   \item{data}{The simulated data}
#'   \item{plot_width}{ggplot object showing CI width vs lambda}
#'   \item{plot_CI}{ggplot object showing CI bounds vs log(lambda)}
#'   \item{df_lambda_width}{Data frame with lambda and width values}
#'   \item{df_Psi}{Data frame with lambda and parameter estimates}
#'
#' @export
#' @examples
#' \dontrun{
#' # Basic usage
#' results <- plot_ate_lambda_simulation()
#' print(results$plot_width)
#' print(results$plot_CI)
#'
#' # With more lambda values
#' results <- plot_ate_lambda_simulation(n_lambda = 20)
#'
#' # With parallel processing (requires doParallel setup)
#' library(doParallel)
#' registerDoParallel(cores = 4)
#' results <- plot_ate_lambda_simulation(to_parallel = TRUE)
#' }
plot_ate_lambda_simulation <- function(n_sim = 200,
                                       n_bootstrap = 200,
                                       lambda_min = -7,
                                       lambda_max = -1,
                                       n_lambda = 10,
                                       a1 = 1,
                                       a2 = 0.1,
                                       b1 = 3,
                                       family_y = "gaussian",
                                       to_parallel = FALSE,
                                       Psi_true = NULL) {
  
  cat("Step 1: Simulating data...\n")
  data_sim <- simulate_ate_data(n_sim = n_sim, a1 = a1, a2 = a2, b1 = b1)
  
  cat("Step 2: Creating tuning parameter object...\n")
  tuner <- ateTuneHyperparam$new(
    data = data_sim,
    n_bootstrap = n_bootstrap,
    family_y = family_y
  )
  
  cat("Step 3: Testing lambda values from", lambda_min, "to", lambda_max, "...\n")
  lambda_grid <- 10^seq(lambda_max, lambda_min, length.out = n_lambda)
  
  cat("   Computing bootstrap CI for each lambda...\n")
  cat("   (This may take a few minutes depending on n_bootstrap and n_lambda)\n")
  tuner$add_lambda(lambda_grid = lambda_grid, to_parallel = to_parallel)
  
  cat("Step 4: Extracting results...\n")
  df_lambda_width <- tuner$get_lambda_df()
  df_Psi <- tuner$get_Psi_df()
  
  cat("Step 5: Creating plots...\n")
  plot_width <- tuner$plot_width(type_CI = "wald")$p1 +
    ggplot2::ggtitle("ATE: Wald Interval Width vs Lambda") +
    ggplot2::theme_minimal()
  
  plot_CI <- tuner$plot_CI(Psi = Psi_true) +
    ggplot2::ggtitle("ATE: Confidence Intervals vs log10(Lambda)") +
    ggplot2::theme_minimal()
  
  cat("Done!\n\n")
  cat("Recommended lambda (plateau method):\n")
  lambda_plateau <- tuner$select_lambda_pleateau_wald(df_lambda_width)
  cat("  Lambda plateau =", lambda_plateau, "\n\n")
  
  return(list(
    tuner = tuner,
    data = data_sim,
    plot_width = plot_width,
    plot_CI = plot_CI,
    df_lambda_width = df_lambda_width,
    df_Psi = df_Psi,
    lambda_plateau = lambda_plateau
  ))
}


#' Plot Wald interval width as a function of lambda for average density
#'
#' Creates a complete simulation study showing how Wald interval width
#' changes across different lambda values for density estimation.
#'
#' @param n_sim Integer, number of observations (default: 500)
#' @param n_mode Integer, number of modes in mixture (default: 2)
#' @param n_bootstrap Integer, number of bootstrap samples (default: 200)
#' @param bin_width Numeric, bin width for density estimation (default: 0.5)
#' @param epsilon_step Numeric, step size for targeting (default: 0.01)
#' @param lambda_min Numeric, minimum lambda on log10 scale (default: -3)
#' @param lambda_max Numeric, maximum lambda on log10 scale (default: 0)
#' @param n_lambda Integer, number of lambda values to test (default: 10)
#' @param to_parallel Logical, use parallel processing (default: FALSE)
#' @param Psi_true Numeric, true value of parameter for reference line (default: NULL)
#'
#' @return A list containing:
#'   \item{tuner}{The avgDensityTuneHyperparam object with all results}
#'   \item{data}{The simulated data}
#'   \item{plot_width}{ggplot object showing CI width vs lambda}
#'   \item{plot_CI}{ggplot object showing CI bounds vs log(lambda)}
#'   \item{df_lambda_width}{Data frame with lambda and width values}
#'   \item{df_Psi}{Data frame with lambda and parameter estimates}
#'   \item{Psi_true}{The true parameter value}
#'
#' @export
#' @examples
#' \dontrun{
#' # Basic usage
#' results <- plot_density_lambda_simulation()
#' print(results$plot_width)
#' print(results$plot_CI)
#'
#' # With more modes
#' results <- plot_density_lambda_simulation(n_mode = 5)
#'
#' # With parallel processing (requires doParallel setup)
#' library(doParallel)
#' registerDoParallel(cores = 4)
#' results <- plot_density_lambda_simulation(to_parallel = TRUE)
#' }
plot_density_lambda_simulation <- function(n_sim = 500,
                                           n_mode = 2,
                                           n_bootstrap = 200,
                                           bin_width = 0.5,
                                           epsilon_step = 0.01,
                                           lambda_min = -7,
                                           lambda_max = -1,
                                           n_lambda = 10,
                                           to_parallel = FALSE,
                                           Psi_true = NULL) {
  
  cat("Step 1: Simulating density data...\n")
  data_out <- simulate_density_data(n_sim = n_sim, n_mode = n_mode)
  
  # Compute true parameter if not provided
  if (is.null(Psi_true)) {
    x_grid <- seq(-10, 10, length.out = 1000)
    Psi_true <- mean(data_out$f_dsquare(x_grid))
    cat("   True average squared density =", Psi_true, "\n")
  }
  
  cat("Step 2: Creating tuning parameter object...\n")
  tuner <- avgDensityTuneHyperparam$new(
    data = data_out,
    bin_width = bin_width,
    epsilon_step = epsilon_step,
    n_bootstrap = n_bootstrap
  )
  
  cat("Step 3: Testing lambda values from", lambda_min, "to", lambda_max, "...\n")
  lambda_grid <- 10^seq(lambda_max, lambda_min, length.out = n_lambda)
  
  cat("   Computing bootstrap CI for each lambda...\n")
  cat("   (This may take a few minutes depending on n_bootstrap and n_lambda)\n")
  tuner$add_lambda(lambda_grid = lambda_grid, to_parallel = to_parallel)
  
  cat("Step 4: Extracting results...\n")
  df_lambda_width <- tuner$get_lambda_df()
  df_Psi <- tuner$get_Psi_df()
  
  cat("Step 5: Creating plots...\n")
  plot_width <- tuner$plot_width(type_CI = "wald")$p1 +
    ggplot2::ggtitle("Average Density: Wald Interval Width vs Lambda") +
    ggplot2::theme_minimal()
  
  plot_CI <- tuner$plot_CI(Psi = Psi_true) +
    ggplot2::ggtitle("Average Density: Confidence Intervals vs log10(Lambda)") +
    ggplot2::geom_hline(yintercept = Psi_true, linetype = 2, color = "red") +
    ggplot2::annotate("text", x = -Inf, y = Psi_true, label = "True value",
                      vjust = -0.5, hjust = -0.1, color = "red") +
    ggplot2::theme_minimal()
  
  cat("Done!\n\n")
  cat("Recommended lambda (plateau method):\n")
  lambda_plateau <- tuner$select_lambda_pleateau_wald(df_lambda_width)
  cat("  Lambda plateau =", lambda_plateau, "\n\n")
  
  return(list(
    tuner = tuner,
    data = data_out,
    plot_width = plot_width,
    plot_CI = plot_CI,
    df_lambda_width = df_lambda_width,
    df_Psi = df_Psi,
    lambda_plateau = lambda_plateau,
    Psi_true = Psi_true
  ))
}
