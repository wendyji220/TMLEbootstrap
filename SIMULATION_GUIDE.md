# Guide: Plotting Wald Intervals vs Lambda

This guide explains how to use the new simulation functions to plot Wald confidence interval widths as a function of the regularization parameter lambda.

## New Files Created

1. **`R/simulations.R`** - Core simulation functions
2. **`examples/quick_demo.R`** - Quick demonstration script
3. **`examples/lambda_simulation_examples.R`** - Comprehensive examples
4. **`examples/README.md`** - Detailed documentation

## Quick Start

### Option 1: Use the Quick Demo

```r
# From R console in the project directory
source("examples/quick_demo.R")
```

This will run both ATE and density simulations with reduced parameters for speed and display the plots interactively.

### Option 2: Use the High-Level Functions

```r
library(TMLEbootstrap)

# For ATE
results <- plot_ate_lambda_simulation()
print(results$plot_width)
print(results$plot_CI)

# For Average Density  
results <- plot_density_lambda_simulation()
print(results$plot_width)
print(results$plot_CI)
```

### Option 3: Manual Control

```r
library(TMLEbootstrap)

# 1. Generate data
data <- simulate_ate_data(n_sim = 200, a1 = 1, a2 = 0.1, b1 = 3)

# 2. Create tuner
tuner <- ateTuneHyperparam$new(
  data = data,
  n_bootstrap = 200,
  family_y = "gaussian"
)

# 3. Test lambda values
lambda_grid <- 10^seq(0, -3, length.out = 10)
tuner$add_lambda(lambda_grid = lambda_grid)

# 4. Get results and plot
df_width <- tuner$get_lambda_df()
tuner$plot_width(type_CI = "wald")
tuner$plot_CI()

# 5. Find optimal lambda
lambda_opt <- tuner$select_lambda_pleateau_wald(df_width)
```

## Available Functions

### Data Simulation

#### `simulate_ate_data(n_sim, a1 = 1, a2 = 0.1, b1 = 3)`
Generates synthetic data for Average Treatment Effect estimation.

**Parameters:**
- `n_sim`: Sample size
- `a1`: Controls outcome nonlinearity
- `a2`: Controls treatment assignment complexity  
- `b1`: Treatment effect magnitude

**Returns:** List with `Y`, `A`, `W`, `X_matrix`, `all_df`

#### `simulate_density_data(n_sim, n_mode = 2)`
Generates synthetic data from Gaussian mixture for density estimation.

**Parameters:**
- `n_sim`: Sample size
- `n_mode`: Number of modes in mixture

**Returns:** List with `x`, `f_d`, `f_dsquare`

### Complete Simulation Pipeline

#### `plot_ate_lambda_simulation(...)`
Runs complete ATE simulation with automatic plotting.

**Key Parameters:**
- `n_sim = 200`: Sample size
- `n_bootstrap = 200`: Bootstrap samples
- `n_lambda = 10`: Number of lambda values
- `lambda_min = -3`: Min lambda (log10 scale)
- `lambda_max = 0`: Max lambda (log10 scale)
- `family_y = "gaussian"`: Outcome family
- `to_parallel = FALSE`: Use parallel processing

**Returns:** List with `tuner`, `data`, `plot_width`, `plot_CI`, `df_lambda_width`, `df_Psi`, `lambda_plateau`

#### `plot_density_lambda_simulation(...)`
Runs complete density simulation with automatic plotting.

**Key Parameters:**
- `n_sim = 500`: Sample size
- `n_mode = 2`: Number of modes
- `n_bootstrap = 200`: Bootstrap samples
- `bin_width = 0.5`: Bin width for density
- `epsilon_step = 0.01`: TMLE step size
- Plus lambda parameters same as ATE

**Returns:** Same as ATE plus `Psi_true`

## Understanding the Output

### Plot 1: Width vs Lambda
Shows how the width of the Wald confidence interval changes with lambda (on log scale). 

- **X-axis**: log10(lambda)
- **Y-axis**: Width of confidence interval
- **Interpretation**: The plateau method finds where width stabilizes

### Plot 2: CI Bounds vs Lambda
Shows the confidence interval bounds at each lambda value.

- **X-axis**: log10(lambda)  
- **Y-axis**: Parameter estimate
- **Points**: Center of CI
- **Error bars**: CI bounds
- **Dashed line**: True parameter value (if known)

### Lambda Plateau
The recommended lambda value where the CI width reaches a plateau, suggesting a good bias-variance tradeoff.

## Examples

### Example 1: Basic ATE Simulation

```r
results <- plot_ate_lambda_simulation(
  n_sim = 200,
  n_bootstrap = 200,
  n_lambda = 10
)

# View plots
print(results$plot_width)
print(results$plot_CI)

# Get optimal lambda
cat("Optimal lambda:", results$lambda_plateau)

# Save plots
ggsave("ate_width.pdf", results$plot_width, width = 8, height = 6)
ggsave("ate_ci.pdf", results$plot_CI, width = 8, height = 6)
```

### Example 2: Density with Multiple Modes

```r
results <- plot_density_lambda_simulation(
  n_sim = 500,
  n_mode = 5,  # 5 modes
  n_bootstrap = 200,
  n_lambda = 15
)

print(results$plot_width)
cat("True parameter:", results$Psi_true)
cat("Estimated at optimal lambda:", 
    results$df_Psi$Psi[which.min(abs(results$df_Psi$lambda - results$lambda_plateau))])
```

### Example 3: Parallel Processing

```r
library(doParallel)
registerDoParallel(cores = 4)

results <- plot_ate_lambda_simulation(
  n_sim = 300,
  n_bootstrap = 500,  # More bootstrap samples
  n_lambda = 20,      # More lambda values
  to_parallel = TRUE
)

print(results$plot_width)
```

### Example 4: Custom Analysis

```r
# Generate data
data <- simulate_ate_data(n_sim = 250, a1 = 1.5, b1 = 4)

# Create tuner with custom settings
tuner <- ateTuneHyperparam$new(
  data = data,
  n_bootstrap = 150,
  family_y = "gaussian"
)

# Test specific lambda values
lambda_grid <- c(1, 0.5, 0.1, 0.05, 0.01, 0.005, 0.001)
tuner$add_lambda(lambda_grid = lambda_grid)

# Get detailed results
df_width <- tuner$get_lambda_df()
df_psi <- tuner$get_Psi_df()

# Custom plotting
library(ggplot2)
ggplot(df_width, aes(x = log10(lambda), y = width)) +
  geom_line() +
  geom_point() +
  labs(title = "Custom CI Width Analysis",
       x = "log10(Lambda)",
       y = "CI Width") +
  theme_minimal()
```

## Tips and Best Practices

1. **Start Small**: Use small `n_bootstrap` (50-100) for initial testing, then increase for final analysis

2. **Lambda Range**: 
   - Start with `lambda_min = -3` and `lambda_max = 0`
   - Adjust based on where you see the plateau
   - Use more `n_lambda` points for smoother curves

3. **Parallel Processing**:
   - Setup: `library(doParallel); registerDoParallel(cores = 4)`
   - Use `to_parallel = TRUE` in simulation functions
   - Significant speedup for large `n_bootstrap` and `n_lambda`

4. **Interpreting Results**:
   - Look for where CI width plateaus (stabilizes)
   - Compare parameter estimates at different lambdas
   - Check if true value (if known) is covered by CIs

5. **Saving Results**:
   ```r
   # Save plots
   ggsave("plot.pdf", results$plot_width, width = 8, height = 6)
   
   # Save data
   write.csv(results$df_lambda_width, "width_data.csv", row.names = FALSE)
   write.csv(results$df_Psi, "estimates.csv", row.names = FALSE)
   ```

## Troubleshooting

**Problem**: "Package 'truncnorm' required"  
**Solution**: `install.packages("truncnorm")`

**Problem**: Simulation is too slow  
**Solution**: 
- Reduce `n_bootstrap` (e.g., from 200 to 50)
- Reduce `n_lambda` (e.g., from 10 to 5)
- Enable parallel processing

**Problem**: Memory issues  
**Solution**: 
- Reduce `n_sim`
- Run lambda values sequentially instead of storing all results

**Problem**: Plots not displaying  
**Solution**: 
- Make sure ggplot2 is installed
- Use `print(results$plot_width)` explicitly
- Check if running in RStudio or R console

## References

For more details on the methodology, see:
- Test files in `tests/testthat/`
- Original implementation in `R/tuneHyperparam.R`
- Package documentation: `?ateTuneHyperparam`, `?avgDensityTuneHyperparam`

## Getting Help

For comprehensive examples, see:
- `examples/quick_demo.R` - Interactive demonstration
- `examples/lambda_simulation_examples.R` - Six detailed examples
- `examples/README.md` - Detailed parameter documentation
