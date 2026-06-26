# 🚀 START HERE: Lambda Simulation Quick Start

## What This Does

Easily create plots showing how Wald confidence intervals change with the regularization parameter lambda for:
- **ATE** (Average Treatment Effect)
- **Average Density** estimation

## 30-Second Quick Start

```r
library(TMLEbootstrap)

# Run simulation and get plots
results <- plot_ate_lambda_simulation()

# View the plots
print(results$plot_width)  # Width vs lambda
print(results$plot_CI)     # CI bounds vs lambda

# Get optimal lambda
cat("Optimal lambda:", results$lambda_plateau)
```

That's it! 🎉

## What You Get

Two plots:
1. **Width Plot**: Shows where CI width plateaus (optimal lambda)
2. **CI Plot**: Shows parameter estimates at each lambda

Plus:
- Optimal lambda recommendation
- All raw data
- Customizable ggplot2 objects

## Try It Now

### Option 1: Run Example Script (Easiest)
```r
source("examples/simple_example.R")
```

### Option 2: Interactive Demo
```r
source("examples/quick_demo.R")
```

### Option 3: One Function Call
```r
library(TMLEbootstrap)

# ATE
results_ate <- plot_ate_lambda_simulation()
print(results_ate$plot_width)

# Density
results_density <- plot_density_lambda_simulation()
print(results_density$plot_width)
```

## Common Customizations

### Fast Version (for testing)
```r
results <- plot_ate_lambda_simulation(
  n_sim = 100,
  n_bootstrap = 50,
  n_lambda = 5
)
```

### High Quality (for publication)
```r
results <- plot_ate_lambda_simulation(
  n_sim = 500,
  n_bootstrap = 500,
  n_lambda = 20
)
ggsave("figure.pdf", results$plot_width, width = 8, height = 6)
```

### Different Lambda Range
```r
results <- plot_ate_lambda_simulation(
  lambda_min = -4,  # 10^-4
  lambda_max = 1,   # 10^1
  n_lambda = 15
)
```

### Parallel Processing (faster)
```r
library(doParallel)
registerDoParallel(cores = 4)

results <- plot_ate_lambda_simulation(
  n_bootstrap = 500,
  to_parallel = TRUE
)
```

## Save Your Results

```r
results <- plot_ate_lambda_simulation()

# Save plots
ggsave("width_plot.pdf", results$plot_width, width = 8, height = 6)
ggsave("ci_plot.pdf", results$plot_CI, width = 8, height = 6)

# Save data
write.csv(results$df_Psi, "estimates.csv", row.names = FALSE)
write.csv(results$df_lambda_width, "widths.csv", row.names = FALSE)
```

## Customize Plots

```r
results <- plot_ate_lambda_simulation()

# Modify the plot
results$plot_width + 
  labs(title = "My Custom Title") +
  theme_bw()

# Save customized version
ggsave("custom_plot.pdf", width = 8, height = 6)
```

## What's Available

### Functions
- `simulate_ate_data()` - Generate ATE data
- `simulate_density_data()` - Generate density data
- `plot_ate_lambda_simulation()` - Complete ATE pipeline
- `plot_density_lambda_simulation()` - Complete density pipeline

### Examples
- `examples/simple_example.R` - Minimal examples
- `examples/quick_demo.R` - Interactive demo
- `examples/lambda_simulation_examples.R` - 6 comprehensive examples

### Documentation
- `QUICK_REFERENCE.md` - Quick lookup (read this next!)
- `SIMULATION_GUIDE.md` - Complete guide
- `NEW_FEATURES.md` - Feature overview
- `SUMMARY.md` - Detailed summary

## Need Help?

1. **Quick questions**: See `QUICK_REFERENCE.md`
2. **Detailed guide**: See `SIMULATION_GUIDE.md`
3. **Function help**: `?plot_ate_lambda_simulation`
4. **Examples**: Run files in `examples/` directory

## Troubleshooting

| Problem | Solution |
|---------|----------|
| Package 'truncnorm' required | `install.packages("truncnorm")` |
| Too slow | Reduce `n_bootstrap` and `n_lambda` |
| Want faster | Use `to_parallel = TRUE` |
| Memory issues | Reduce `n_sim` |

## Next Steps

1. ✅ Run: `source("examples/simple_example.R")`
2. 📖 Read: `QUICK_REFERENCE.md`
3. 🔬 Try: Customize parameters for your needs
4. 📊 Create: Publication-ready plots
5. 🎓 Learn: Work through `lambda_simulation_examples.R`

## Performance Guide

| Speed | n_bootstrap | n_lambda | Time |
|-------|-------------|----------|------|
| Fast | 50 | 5 | ~30s |
| Normal | 200 | 10 | ~2min |
| High Quality | 500 | 20 | ~10min |

## Key Parameters

### ATE
- `n_sim`: Sample size (default: 200)
- `n_bootstrap`: Bootstrap samples (default: 200)
- `n_lambda`: Lambda values to test (default: 10)
- `family_y`: "gaussian" or "binomial"

### Density
- `n_sim`: Sample size (default: 500)
- `n_mode`: Number of mixture modes (default: 2)
- `n_bootstrap`: Bootstrap samples (default: 200)
- `bin_width`: Bin width (default: 0.5)

## Example Output

```r
results <- plot_ate_lambda_simulation()

# What you get:
results$plot_width       # ggplot: Width vs lambda
results$plot_CI          # ggplot: CI vs log(lambda)
results$lambda_plateau   # Optimal lambda
results$df_lambda_width  # Data frame with widths
results$df_Psi           # Data frame with estimates
results$tuner            # Full tuning object
results$data             # Simulated data
```

## Ready to Start?

```r
# Copy and paste this:
source("examples/simple_example.R")
```

Or:

```r
# Copy and paste this:
library(TMLEbootstrap)
results <- plot_ate_lambda_simulation()
print(results$plot_width)
print(results$plot_CI)
cat("Optimal lambda:", results$lambda_plateau)
```

---

**That's all you need to get started!** 🎉

For more details, see `QUICK_REFERENCE.md` next.
