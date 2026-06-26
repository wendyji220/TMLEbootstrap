################################################################################
# Example Script: Plotting Wald Intervals vs Lambda
# 
# This script demonstrates how to use the simulation functions to create
# plots showing how Wald confidence interval widths change as a function
# of the regularization parameter lambda.
################################################################################

library(TMLEbootstrap)
library(ggplot2)

################################################################################
# Example 1: ATE (Average Treatment Effect) Simulation
################################################################################

cat("\n=== Example 1: ATE Simulation ===\n")

# Quick run with default parameters
results_ate <- plot_ate_lambda_simulation(
  n_sim = 200,           # Sample size
  n_bootstrap = 200,     # Number of bootstrap samples
  n_lambda = 10,         # Number of lambda values to test
  lambda_min = -3,       # Minimum lambda (10^-3)
  lambda_max = 0,        # Maximum lambda (10^0)
  family_y = "gaussian"  # Outcome family
)

# View the plots
print(results_ate$plot_width)
print(results_ate$plot_CI)

# Access the results
cat("\nLambda plateau:", results_ate$lambda_plateau, "\n")
head(results_ate$df_lambda_width)
head(results_ate$df_Psi)

# Save plots
# ggsave("ate_width_vs_lambda.pdf", results_ate$plot_width, width = 8, height = 6)
# ggsave("ate_CI_vs_lambda.pdf", results_ate$plot_CI, width = 8, height = 6)


################################################################################
# Example 2: Average Density Simulation
################################################################################

cat("\n=== Example 2: Average Density Simulation ===\n")

# Quick run with default parameters
results_density <- plot_density_lambda_simulation(
  n_sim = 500,           # Sample size
  n_mode = 2,            # Number of modes in mixture
  n_bootstrap = 200,     # Number of bootstrap samples
  n_lambda = 10,         # Number of lambda values to test
  bin_width = 0.5,       # Bin width for density estimation
  epsilon_step = 0.01,   # Step size for targeting
  lambda_min = -3,       # Minimum lambda (10^-3)
  lambda_max = 0         # Maximum lambda (10^0)
)

# View the plots
print(results_density$plot_width)
print(results_density$plot_CI)

# Access the results
cat("\nTrue parameter value:", results_density$Psi_true, "\n")
cat("Lambda plateau:", results_density$lambda_plateau, "\n")
head(results_density$df_lambda_width)
head(results_density$df_Psi)

# Save plots
# ggsave("density_width_vs_lambda.pdf", results_density$plot_width, width = 8, height = 6)
# ggsave("density_CI_vs_lambda.pdf", results_density$plot_CI, width = 8, height = 6)


################################################################################
# Example 3: More Detailed ATE Analysis
################################################################################

cat("\n=== Example 3: Detailed ATE Analysis ===\n")

# Simulate data separately for more control
set.seed(123)
data_sim <- simulate_ate_data(
  n_sim = 300,
  a1 = 1.5,    # Control outcome nonlinearity
  a2 = 0.2,    # Control treatment assignment complexity
  b1 = 4       # Treatment effect magnitude
)

# Check the data structure
str(data_sim)

# Create tuner manually for more flexibility
tuner_ate <- ateTuneHyperparam$new(
  data = data_sim,
  n_bootstrap = 100,
  family_y = "gaussian"
)

# Test multiple lambda values
lambda_grid <- 10^seq(0, -4, length.out = 15)
tuner_ate$add_lambda(lambda_grid = lambda_grid, to_parallel = FALSE)

# Get results
df_width <- tuner_ate$get_lambda_df()
df_psi <- tuner_ate$get_Psi_df()

# Create custom plots
p1 <- tuner_ate$plot_width(type_CI = "wald")$p1 +
  labs(title = "Custom ATE Analysis",
       subtitle = paste("n =", nrow(data_sim$W), "| Bootstrap samples = 100")) +
  theme_bw()

p2 <- tuner_ate$plot_CI() +
  labs(title = "Parameter Estimates Across Lambda",
       subtitle = "Dotted lines show confidence intervals") +
  theme_bw()

print(p1)
print(p2)

# Find optimal lambda
lambda_opt <- tuner_ate$select_lambda_pleateau_wald(df_width)
cat("\nOptimal lambda (plateau method):", lambda_opt, "\n")


################################################################################
# Example 4: Comparing Different Density Scenarios
################################################################################

cat("\n=== Example 4: Comparing Different Number of Modes ===\n")

# Compare 1-mode vs 3-mode density
compare_modes <- function(n_mode) {
  cat("\nTesting with", n_mode, "mode(s)...\n")
  
  results <- plot_density_lambda_simulation(
    n_sim = 400,
    n_mode = n_mode,
    n_bootstrap = 100,
    n_lambda = 8,
    bin_width = 0.3,
    epsilon_step = 0.01
  )
  
  # Modify plot title
  results$plot_width <- results$plot_width +
    labs(subtitle = paste("Number of modes:", n_mode))
  
  return(results)
}

results_1mode <- compare_modes(1)
results_3mode <- compare_modes(3)

# Display plots side by side (requires gridExtra or patchwork)
# library(gridExtra)
# grid.arrange(results_1mode$plot_width, results_3mode$plot_width, ncol = 2)


################################################################################
# Example 5: Using Parallel Processing (Optional)
################################################################################

cat("\n=== Example 5: Parallel Processing ===\n")
cat("Uncomment the code below to use parallel processing\n")

# # Setup parallel backend
# library(doParallel)
# cl <- makeCluster(4)  # Use 4 cores
# registerDoParallel(cl)
# 
# # Run with parallel processing
# results_parallel <- plot_ate_lambda_simulation(
#   n_sim = 200,
#   n_bootstrap = 500,  # More bootstrap samples
#   n_lambda = 20,      # More lambda values
#   to_parallel = TRUE
# )
# 
# print(results_parallel$plot_width)
# 
# # Stop cluster
# stopCluster(cl)


################################################################################
# Example 6: Export Results for Further Analysis
################################################################################

cat("\n=== Example 6: Export Results ===\n")

# Run simulation
results <- plot_ate_lambda_simulation(n_sim = 150, n_bootstrap = 100, n_lambda = 8)

# Export data frames
# write.csv(results$df_lambda_width, "lambda_width_results.csv", row.names = FALSE)
# write.csv(results$df_Psi, "lambda_psi_results.csv", row.names = FALSE)

# Create a summary report
summary_report <- data.frame(
  parameter = "ATE",
  sample_size = 150,
  n_bootstrap = 100,
  n_lambda_tested = 8,
  lambda_plateau = results$lambda_plateau,
  Psi_at_plateau = results$df_Psi$Psi[which.min(abs(results$df_Psi$lambda - results$lambda_plateau))],
  se_Psi_at_plateau = results$df_Psi$se_Psi[which.min(abs(results$df_Psi$lambda - results$lambda_plateau))]
)

print(summary_report)
# write.csv(summary_report, "simulation_summary.csv", row.names = FALSE)


cat("\n=== All examples completed! ===\n")
