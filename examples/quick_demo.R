################################################################################
# Quick Demo: Plot Wald Intervals vs Lambda
#
# This is a minimal example to quickly generate plots showing how
# Wald confidence interval widths change as a function of lambda.
#
# Usage: source("examples/quick_demo.R")
################################################################################

# Load the package (or source the files if not installed)
library(TMLEbootstrap)
# OR if package not built yet:
# source("R/simulations.R")
# source("R/tuneHyperparam.R")
# ... (source other required files)

################################################################################
# Demo 1: ATE Simulation (Fast version)
################################################################################

cat("\n========================================\n")
cat("Demo 1: ATE Simulation\n")
cat("========================================\n\n")

# Run with reduced parameters for speed
results_ate <- plot_ate_lambda_simulation(
  n_sim = 150,          # Smaller sample for speed
  n_bootstrap = 50,     # Fewer bootstrap samples for speed
  n_lambda = 6,         # Fewer lambda values for speed
  lambda_min = -2,
  lambda_max = 0,
  family_y = "gaussian"
)

cat("\n--- Results Summary ---\n")
cat("Optimal lambda (plateau):", results_ate$lambda_plateau, "\n")
cat("\nParameter estimates at different lambdas:\n")
print(results_ate$df_Psi)

cat("\n--- Displaying Plots ---\n")
print(results_ate$plot_width)
readline(prompt = "Press [Enter] to see next plot...")
print(results_ate$plot_CI)


################################################################################
# Demo 2: Density Simulation (Fast version)
################################################################################

cat("\n\n========================================\n")
cat("Demo 2: Average Density Simulation\n")
cat("========================================\n\n")

readline(prompt = "Press [Enter] to continue with density simulation...")

# Run with reduced parameters for speed
results_density <- plot_density_lambda_simulation(
  n_sim = 300,          # Smaller sample for speed
  n_mode = 2,           # 2 modes
  n_bootstrap = 50,     # Fewer bootstrap samples for speed
  n_lambda = 6,         # Fewer lambda values for speed
  bin_width = 0.5,
  epsilon_step = 0.01,
  lambda_min = -2,
  lambda_max = 0
)

cat("\n--- Results Summary ---\n")
cat("True parameter value:", results_density$Psi_true, "\n")
cat("Optimal lambda (plateau):", results_density$lambda_plateau, "\n")
cat("\nParameter estimates at different lambdas:\n")
print(results_density$df_Psi)

cat("\n--- Displaying Plots ---\n")
print(results_density$plot_width)
readline(prompt = "Press [Enter] to see next plot...")
print(results_density$plot_CI)


################################################################################
# Save plots (optional)
################################################################################

cat("\n\n========================================\n")
cat("Saving Plots\n")
cat("========================================\n\n")

save_plots <- readline(prompt = "Save plots to PDF? (y/n): ")

if (tolower(save_plots) == "y") {
  # Create output directory if it doesn't exist
  if (!dir.exists("output")) dir.create("output")
  
  # Save ATE plots
  ggsave("output/ate_width_vs_lambda.pdf", 
         results_ate$plot_width, 
         width = 8, height = 6)
  ggsave("output/ate_CI_vs_lambda.pdf", 
         results_ate$plot_CI, 
         width = 8, height = 6)
  
  # Save density plots
  ggsave("output/density_width_vs_lambda.pdf", 
         results_density$plot_width, 
         width = 8, height = 6)
  ggsave("output/density_CI_vs_lambda.pdf", 
         results_density$plot_CI, 
         width = 8, height = 6)
  
  cat("\nPlots saved to 'output/' directory!\n")
} else {
  cat("\nPlots not saved.\n")
}

cat("\n========================================\n")
cat("Demo Complete!\n")
cat("========================================\n\n")

cat("To run more detailed simulations, see:\n")
cat("  - examples/lambda_simulation_examples.R\n")
cat("  - examples/README.md\n\n")
