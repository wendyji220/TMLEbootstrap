################################################################################
# Simple Example: One-Line Simulation
#
# This is the absolute simplest way to generate the plots.
# Just run this file and you'll get the plots!
################################################################################

# Load required packages
library(TMLEbootstrap)
library(ggplot2)

# If package not installed, source the files:
# source("R/simulations.R")
# source("R/tuneHyperparam.R")
# source("R/comprehensiveBootstrap.R")
# source("R/ateBootstrap.R")
# source("R/avgDensityBootstrap.R")
# ... etc

################################################################################
# ONE-LINE EXAMPLES
################################################################################

# Example 1: ATE Simulation
cat("\n=== Running ATE Simulation ===\n")
cat("This will take about 1-2 minutes...\n\n")

ate_results <- plot_ate_lambda_simulation()

cat("\n=== ATE Results ===\n")
cat("Optimal lambda:", ate_results$lambda_plateau, "\n\n")

# Display plots
print(ate_results$plot_width)
cat("\nPress Enter to see the CI plot...\n")
readline()
print(ate_results$plot_CI)


# Example 2: Density Simulation  
cat("\n\n=== Running Density Simulation ===\n")
cat("This will take about 1-2 minutes...\n\n")

density_results <- plot_density_lambda_simulation()

cat("\n=== Density Results ===\n")
cat("True parameter:", density_results$Psi_true, "\n")
cat("Optimal lambda:", density_results$lambda_plateau, "\n\n")

# Display plots
print(density_results$plot_width)
cat("\nPress Enter to see the CI plot...\n")
readline()
print(density_results$plot_CI)


################################################################################
# DONE!
################################################################################

cat("\n\n=== Simulation Complete! ===\n")
cat("\nYou now have two result objects:\n")
cat("  - ate_results\n")
cat("  - density_results\n\n")
cat("Each contains:\n")
cat("  $plot_width - Width of CI vs lambda\n")
cat("  $plot_CI - CI bounds vs log(lambda)\n")
cat("  $lambda_plateau - Recommended lambda\n")
cat("  $df_lambda_width - Data frame with results\n")
cat("  $df_Psi - Parameter estimates\n\n")

cat("To save plots:\n")
cat('  ggsave("ate_width.pdf", ate_results$plot_width)\n')
cat('  ggsave("density_width.pdf", density_results$plot_width)\n\n')
