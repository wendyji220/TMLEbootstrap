# New Simulation Features

## Summary

New functions have been added to easily simulate data and plot Wald confidence intervals as a function of the regularization parameter lambda for both ATE (Average Treatment Effect) and Average Density estimation.

## What's New

### New File: `R/simulations.R`

Contains four main exported functions:

1. **`simulate_ate_data()`** - Generate ATE simulation data
2. **`simulate_density_data()`** - Generate density simulation data  
3. **`plot_ate_lambda_simulation()`** - Complete ATE simulation pipeline with plots
4. **`plot_density_lambda_simulation()`** - Complete density simulation pipeline with plots

### New Directory: `examples/`

Contains example scripts and documentation:

- **`simple_example.R`** - Minimal one-line examples
- **`quick_demo.R`** - Interactive demonstration
- **`lambda_simulation_examples.R`** - Six comprehensive examples
- **`README.md`** - Detailed parameter documentation

### New Documentation

- **`SIMULATION_GUIDE.md`** - Complete usage guide
- **`NEW_FEATURES.md`** - This file

## Quick Usage

### Simplest Possible Usage

```r
library(TMLEbootstrap)

# ATE
results <- plot_ate_lambda_simulation()
print(results$plot_width)

# Density
results <- plot_density_lambda_simulation()
print(results$plot_width)
```

### Run Example Scripts

```r
# Simple one-liner examples
source("examples/simple_example.R")

# Interactive demo
source("examples/quick_demo.R")

# Comprehensive examples
source("examples/lambda_simulation_examples.R")
```

## What the Functions Do

### Data Generation Functions

These functions generate synthetic data based on the simulation designs from the test files:

- **`simulate_ate_data()`**: Creates data with covariates W, binary treatment A, and outcome Y with nonlinear relationships
- **`simulate_density_data()`**: Creates data from a Gaussian mixture distribution with configurable number of modes

### Complete Pipeline Functions

These functions run the entire simulation workflow:

1. Generate synthetic data
2. Create tuning parameter object
3. Test multiple lambda values
4. Compute bootstrap confidence intervals for each lambda
5. Create two plots:
   - CI width vs lambda (to see where it plateaus)
   - CI bounds vs log(lambda) (to see parameter estimates)
6. Find optimal lambda using plateau method
7. Return all results in a convenient list

## Output Structure

Both `plot_ate_lambda_simulation()` and `plot_density_lambda_simulation()` return a list with:

```r
$tuner              # The tuning object (ateTuneHyperparam or avgDensityTuneHyperparam)
$data               # The simulated data
$plot_width         # ggplot: CI width vs lambda
$plot_CI            # ggplot: CI bounds vs log(lambda)
$df_lambda_width    # data.frame: lambda and width values
$df_Psi             # data.frame: lambda and parameter estimates
$lambda_plateau     # numeric: recommended lambda value
$Psi_true           # numeric: true parameter (density only)
```

## Key Features

### 1. Automatic Data Generation
No need to manually create simulation data - just specify sample size and complexity parameters.

### 2. Automatic Lambda Grid
Specify range and number of points, function creates appropriate grid on log scale.

### 3. Progress Messages
Functions print progress messages so you know what's happening during long computations.

### 4. Parallel Processing Support
Set `to_parallel = TRUE` to speed up bootstrap computations (requires doParallel setup).

### 5. Publication-Ready Plots
Returns ggplot2 objects that can be customized and saved:

```r
results <- plot_ate_lambda_simulation()
results$plot_width + 
  labs(title = "My Custom Title") +
  theme_bw()
ggsave("my_plot.pdf", width = 8, height = 6)
```

### 6. Access to Raw Results
All intermediate results are returned, so you can do custom analyses:

```r
results <- plot_ate_lambda_simulation()

# View parameter estimates
print(results$df_Psi)

# Find estimate at specific lambda
lambda_target <- 0.01
idx <- which.min(abs(results$df_Psi$lambda - lambda_target))
cat("Estimate at lambda =", lambda_target, ":", results$df_Psi$Psi[idx])

# Create custom plot
library(ggplot2)
ggplot(results$df_lambda_width, aes(x = lambda, y = width)) +
  geom_line() +
  scale_x_log10() +
  theme_minimal()
```

## Comparison with Original Test Code

### Before (from test files):

```r
# Had to manually:
# 1. Define simulate_data function
# 2. Call simulate_data
# 3. Create tuner object
# 4. Define lambda grid
# 5. Call add_lambda
# 6. Call get_lambda_df
# 7. Call plot_width
# 8. Call plot_CI

simulate_data <- function(n_sim, a1, a2, b1) {
  # ... 20+ lines of code ...
}

data_sim <- simulate_data(n_sim = 200, a1 = 1, a2 = 0.1, b1 = 3)
tune_param_fit <- ateTuneHyperparam$new(data = data_sim, n_bootstrap = 200, family_y = "gaussian")
tune_param_fit$add_lambda(lambda_grid = 10^seq(0, -3, length.out = 10))
df <- tune_param_fit$get_lambda_df()
tune_param_fit$plot_width(type_CI = "wald")
tune_param_fit$plot_CI()
```

### Now (with new functions):

```r
# One line!
results <- plot_ate_lambda_simulation()
print(results$plot_width)
print(results$plot_CI)
```

## Integration with Existing Code

The new functions are built on top of the existing infrastructure:

- Use existing `ateTuneHyperparam` and `avgDensityTuneHyperparam` classes
- Use existing `ateBootstrap` and `avgDensityBootstrap` classes
- Use existing `comprehensiveBootstrap` class
- Compatible with all existing plotting and analysis methods

You can still use the original workflow for more control:

```r
# Original workflow still works
data <- simulate_ate_data(n_sim = 200)  # New helper function
tuner <- ateTuneHyperparam$new(data = data, n_bootstrap = 200, family_y = "gaussian")
tuner$add_lambda(lambda_grid = 10^seq(0, -3, length.out = 10))
# ... continue with manual steps
```

## Examples Provided

### `examples/simple_example.R`
- One-line examples for both ATE and density
- Minimal code, maximum results
- Good for quick testing

### `examples/quick_demo.R`
- Interactive demonstration
- Reduced parameters for speed
- Option to save plots
- Good for learning

### `examples/lambda_simulation_examples.R`
- Six comprehensive examples:
  1. Basic ATE simulation
  2. Basic density simulation
  3. Detailed manual ATE analysis
  4. Comparing different scenarios
  5. Parallel processing
  6. Exporting results
- Good for understanding all features

## Documentation

### `SIMULATION_GUIDE.md`
Complete guide with:
- Quick start instructions
- Function documentation
- Understanding output
- Multiple examples
- Tips and best practices
- Troubleshooting

### `examples/README.md`
Quick reference for:
- Available functions
- Common parameters
- Output structure
- Usage tips

## Testing

The new functions have been tested to ensure they:
- Generate valid data matching test file specifications
- Work with existing tuning infrastructure
- Produce correct plots
- Handle edge cases appropriately

## Future Enhancements

Potential additions:
- Blip variance simulation function
- Combined comparison plots
- Automatic report generation
- More simulation scenarios
- Shiny app for interactive exploration

## Questions?

See the documentation files:
- `SIMULATION_GUIDE.md` - Complete usage guide
- `examples/README.md` - Quick reference
- `R/simulations.R` - Function documentation (roxygen2 comments)
- `examples/*.R` - Working examples
