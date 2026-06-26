# Lambda Simulation Examples

This directory contains example scripts for running simulations to plot Wald confidence intervals as a function of the regularization parameter lambda.

## Quick Start

### For ATE (Average Treatment Effect)

```r
library(TMLEbootstrap)

# Run simulation and create plots
results <- plot_ate_lambda_simulation(
  n_sim = 200,
  n_bootstrap = 200,
  n_lambda = 10
)

# View plots
print(results$plot_width)    # Width of CI vs lambda
print(results$plot_CI)       # CI bounds vs log(lambda)

# Get recommended lambda
cat("Optimal lambda:", results$lambda_plateau)
```

### For Average Density

```r
library(TMLEbootstrap)

# Run simulation and create plots  
results <- plot_density_lambda_simulation(
  n_sim = 500,
  n_mode = 2,
  n_bootstrap = 200,
  n_lambda = 10
)

# View plots
print(results$plot_width)
print(results$plot_CI)

# Get results
cat("True parameter:", results$Psi_true)
cat("Optimal lambda:", results$lambda_plateau)
```

## Available Functions

### Simulation Data Generation

- **`simulate_ate_data(n_sim, a1, a2, b1)`** - Generate ATE simulation data
- **`simulate_density_data(n_sim, n_mode)`** - Generate density estimation data

### Complete Simulation Pipeline

- **`plot_ate_lambda_simulation(...)`** - Run complete ATE simulation with plots
- **`plot_density_lambda_simulation(...)`** - Run complete density simulation with plots

## Parameters

### Common Parameters

- `n_sim` - Number of observations to simulate
- `n_bootstrap` - Number of bootstrap samples (higher = more accurate but slower)
- `n_lambda` - Number of lambda values to test
- `lambda_min` - Minimum lambda on log10 scale (default: -3)
- `lambda_max` - Maximum lambda on log10 scale (default: 0)
- `to_parallel` - Use parallel processing (requires setup with doParallel)

### ATE-specific Parameters

- `a1`, `a2`, `b1` - Parameters controlling data generation complexity
- `family_y` - Family for outcome model ("gaussian" or "binomial")

### Density-specific Parameters

- `n_mode` - Number of modes in the mixture distribution
- `bin_width` - Bin width for density estimation
- `epsilon_step` - Step size for TMLE targeting step

## Output

Both main functions return a list containing:

- `tuner` - The tuning object with all computed results
- `data` - The simulated data
- `plot_width` - ggplot showing CI width vs lambda
- `plot_CI` - ggplot showing CI bounds vs log(lambda)
- `df_lambda_width` - Data frame with lambda and width values
- `df_Psi` - Data frame with parameter estimates for each lambda
- `lambda_plateau` - Recommended lambda value using plateau method

## Example Script

See `lambda_simulation_examples.R` for comprehensive examples including:

1. Basic ATE simulation
2. Basic density simulation
3. Detailed manual analysis
4. Comparing different scenarios
5. Parallel processing setup
6. Exporting results

## Tips

1. **Start small**: Use small `n_bootstrap` (e.g., 50) for testing, then increase for final analysis
2. **Lambda range**: Adjust `lambda_min` and `lambda_max` based on your data scale
3. **Parallel processing**: For large simulations, setup parallel backend:
   ```r
   library(doParallel)
   registerDoParallel(cores = 4)
   results <- plot_ate_lambda_simulation(to_parallel = TRUE)
   ```
4. **Save plots**: 
   ```r
   ggsave("my_plot.pdf", results$plot_width, width = 8, height = 6)
   ```

## Understanding the Plots

### Width Plot
Shows how the width of the Wald confidence interval changes with lambda. The plateau method finds where this width stabilizes, suggesting a good bias-variance tradeoff.

### CI Plot
Shows the actual confidence interval bounds at each lambda value. The horizontal dashed line (if provided) shows the true parameter value for comparison.

## Troubleshooting

- **"Package 'truncnorm' required"**: Install with `install.packages("truncnorm")`
- **Slow execution**: Reduce `n_bootstrap` or `n_lambda`, or enable parallel processing
- **Memory issues**: Reduce `n_sim` or run simulations sequentially rather than storing all results
