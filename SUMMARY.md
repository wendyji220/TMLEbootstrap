# Summary: New Simulation Functions for Lambda Tuning

## 🎯 What Was Created

A complete set of functions and examples to easily simulate data and plot Wald confidence intervals as a function of the regularization parameter lambda.

## 📦 New Files

### Core Implementation
1. **`R/simulations.R`** (374 lines)
   - `simulate_ate_data()` - Generate ATE data
   - `simulate_density_data()` - Generate density data
   - `plot_ate_lambda_simulation()` - Complete ATE pipeline
   - `plot_density_lambda_simulation()` - Complete density pipeline

### Example Scripts
2. **`examples/simple_example.R`** - Minimal one-line examples
3. **`examples/quick_demo.R`** - Interactive demonstration
4. **`examples/lambda_simulation_examples.R`** - Six comprehensive examples

### Documentation
5. **`examples/README.md`** - Parameter reference
6. **`SIMULATION_GUIDE.md`** - Complete usage guide
7. **`NEW_FEATURES.md`** - Feature overview
8. **`QUICK_REFERENCE.md`** - Quick reference card
9. **`SUMMARY.md`** - This file

### Updates
10. **`NAMESPACE`** - Updated to export new functions

## ✨ Key Features

### 1. One-Line Simulation
```r
results <- plot_ate_lambda_simulation()
print(results$plot_width)
```

### 2. Automatic Everything
- Data generation
- Lambda grid creation
- Bootstrap computation
- Plot generation
- Optimal lambda selection

### 3. Publication-Ready Plots
- CI width vs lambda (shows plateau)
- CI bounds vs log(lambda) (shows estimates)
- Customizable ggplot2 objects
- Easy to save and modify

### 4. Complete Results
Returns everything you need:
- Plots
- Data frames
- Optimal lambda
- Raw tuning object
- Simulated data

### 5. Parallel Processing
```r
results <- plot_ate_lambda_simulation(to_parallel = TRUE)
```

## 🚀 Quick Start

### Option 1: Simplest (Recommended for First Try)
```r
source("examples/simple_example.R")
```

### Option 2: Interactive Demo
```r
source("examples/quick_demo.R")
```

### Option 3: Direct Function Call
```r
library(TMLEbootstrap)
results <- plot_ate_lambda_simulation()
print(results$plot_width)
print(results$plot_CI)
```

## 📊 What the Plots Show

### Plot 1: Width vs Lambda
- **Purpose**: Find where CI width plateaus
- **X-axis**: log₁₀(lambda)
- **Y-axis**: Width of Wald confidence interval
- **Interpretation**: Plateau indicates optimal bias-variance tradeoff

### Plot 2: CI Bounds vs Lambda
- **Purpose**: See parameter estimates at each lambda
- **X-axis**: log₁₀(lambda)
- **Y-axis**: Parameter estimate
- **Elements**: Points (estimates), error bars (CIs), dashed line (true value)

## 🎓 Learning Path

1. **Start Here**: Run `source("examples/simple_example.R")`
2. **Understand**: Read `QUICK_REFERENCE.md`
3. **Deep Dive**: Read `SIMULATION_GUIDE.md`
4. **Explore**: Try examples in `lambda_simulation_examples.R`
5. **Customize**: Modify parameters and create your own analyses

## 📝 Example Workflows

### Workflow 1: Quick Test
```r
# Fast version for testing
results <- plot_ate_lambda_simulation(
  n_sim = 100,
  n_bootstrap = 50,
  n_lambda = 5
)
print(results$plot_width)
```

### Workflow 2: Publication Quality
```r
# High quality for paper
results <- plot_ate_lambda_simulation(
  n_sim = 500,
  n_bootstrap = 500,
  n_lambda = 20
)
ggsave("figure1.pdf", results$plot_width, width = 8, height = 6)
ggsave("figure2.pdf", results$plot_CI, width = 8, height = 6)
write.csv(results$df_Psi, "estimates.csv", row.names = FALSE)
```

### Workflow 3: Comparative Study
```r
# Compare different scenarios
results_1mode <- plot_density_lambda_simulation(n_mode = 1)
results_3mode <- plot_density_lambda_simulation(n_mode = 3)
results_5mode <- plot_density_lambda_simulation(n_mode = 5)

# Compare optimal lambdas
c(results_1mode$lambda_plateau,
  results_3mode$lambda_plateau,
  results_5mode$lambda_plateau)
```

### Workflow 4: Custom Analysis
```r
# Generate data
data <- simulate_ate_data(n_sim = 300, a1 = 1.5, b1 = 4)

# Manual tuning for full control
tuner <- ateTuneHyperparam$new(
  data = data,
  n_bootstrap = 200,
  family_y = "gaussian"
)

# Custom lambda grid
tuner$add_lambda(lambda_grid = c(1, 0.5, 0.1, 0.05, 0.01))

# Get results
df_width <- tuner$get_lambda_df()
df_psi <- tuner$get_Psi_df()

# Custom plotting
library(ggplot2)
ggplot(df_width, aes(x = log10(lambda), y = width)) +
  geom_line() + geom_point() +
  theme_minimal()
```

## 🔧 Function Signatures

### Data Generation
```r
simulate_ate_data(n_sim, a1 = 1, a2 = 0.1, b1 = 3)
simulate_density_data(n_sim, n_mode = 2)
```

### Complete Pipeline
```r
plot_ate_lambda_simulation(
  n_sim = 200,
  n_bootstrap = 200,
  lambda_min = -3,
  lambda_max = 0,
  n_lambda = 10,
  a1 = 1,
  a2 = 0.1,
  b1 = 3,
  family_y = "gaussian",
  to_parallel = FALSE,
  Psi_true = NULL
)

plot_density_lambda_simulation(
  n_sim = 500,
  n_mode = 2,
  n_bootstrap = 200,
  bin_width = 0.5,
  epsilon_step = 0.01,
  lambda_min = -3,
  lambda_max = 0,
  n_lambda = 10,
  to_parallel = FALSE,
  Psi_true = NULL
)
```

## 📈 Return Value Structure

```r
list(
  tuner = <tuneHyperparam object>,
  data = <simulated data>,
  plot_width = <ggplot object>,
  plot_CI = <ggplot object>,
  df_lambda_width = <data.frame>,
  df_Psi = <data.frame>,
  lambda_plateau = <numeric>,
  Psi_true = <numeric>  # density only
)
```

## 💻 System Requirements

- R (>= 3.5.0)
- Required packages: TMLEbootstrap, ggplot2, truncnorm, R6
- Optional: doParallel (for parallel processing)

## ⏱️ Performance Guide

| Configuration | Time | Use Case |
|--------------|------|----------|
| n_boot=50, n_lambda=5 | ~30s | Quick testing |
| n_boot=200, n_lambda=10 | ~2min | Standard analysis |
| n_boot=500, n_lambda=20 | ~10min | Publication quality |
| n_boot=1000, n_lambda=30 | ~30min | High precision |

*Times are approximate for n_sim=200 on standard laptop*

## 🎨 Customization Examples

### Modify Plot Appearance
```r
results <- plot_ate_lambda_simulation()

results$plot_width +
  labs(title = "Custom Title",
       subtitle = "My Analysis",
       x = "Log Lambda",
       y = "CI Width") +
  theme_bw() +
  theme(text = element_text(size = 14))
```

### Combine Multiple Results
```r
library(gridExtra)

r1 <- plot_ate_lambda_simulation(n_sim = 100)
r2 <- plot_ate_lambda_simulation(n_sim = 300)
r3 <- plot_ate_lambda_simulation(n_sim = 500)

grid.arrange(r1$plot_width, r2$plot_width, r3$plot_width, ncol = 3)
```

### Export Everything
```r
results <- plot_ate_lambda_simulation()

# Plots
ggsave("width.pdf", results$plot_width, width = 8, height = 6)
ggsave("ci.pdf", results$plot_CI, width = 8, height = 6)

# Data
write.csv(results$df_lambda_width, "width_data.csv", row.names = FALSE)
write.csv(results$df_Psi, "estimates.csv", row.names = FALSE)

# Summary
summary <- data.frame(
  lambda_plateau = results$lambda_plateau,
  Psi_at_plateau = results$df_Psi$Psi[
    which.min(abs(results$df_Psi$lambda - results$lambda_plateau))
  ]
)
write.csv(summary, "summary.csv", row.names = FALSE)
```

## 🔍 Comparison with Original Workflow

### Before (Manual)
```r
# Define simulation function (20+ lines)
simulate_data <- function(...) { ... }

# Generate data
data <- simulate_data(...)

# Create tuner
tuner <- ateTuneHyperparam$new(...)

# Add lambdas
tuner$add_lambda(...)

# Get results
df <- tuner$get_lambda_df()

# Plot
tuner$plot_width()
tuner$plot_CI()
```

### Now (Automatic)
```r
results <- plot_ate_lambda_simulation()
print(results$plot_width)
print(results$plot_CI)
```

**Reduction**: ~30 lines → 2 lines

## 📚 Documentation Files

| File | Purpose | When to Read |
|------|---------|--------------|
| `QUICK_REFERENCE.md` | Quick lookup | First time, reference |
| `SIMULATION_GUIDE.md` | Complete guide | Learning, troubleshooting |
| `NEW_FEATURES.md` | Feature overview | Understanding what's new |
| `examples/README.md` | Parameter details | Customizing parameters |
| `SUMMARY.md` | This file | Overview |

## 🎯 Use Cases

1. **Research**: Test different lambda values for your analysis
2. **Teaching**: Demonstrate regularization and bias-variance tradeoff
3. **Methods Development**: Evaluate new tuning approaches
4. **Simulation Studies**: Generate data and results for papers
5. **Validation**: Check if methods work as expected

## ✅ Next Steps

1. **Try it**: `source("examples/simple_example.R")`
2. **Learn it**: Read `QUICK_REFERENCE.md`
3. **Master it**: Work through `lambda_simulation_examples.R`
4. **Use it**: Apply to your own research

## 🐛 Common Issues

| Issue | Solution |
|-------|----------|
| "truncnorm not found" | `install.packages("truncnorm")` |
| Too slow | Reduce `n_bootstrap` and `n_lambda` |
| Memory error | Reduce `n_sim` |
| Want parallel | Setup doParallel, use `to_parallel = TRUE` |
| Plots not showing | Use `print()` explicitly |

## 📞 Getting Help

1. **Quick help**: See `QUICK_REFERENCE.md`
2. **Detailed help**: See `SIMULATION_GUIDE.md`
3. **Function help**: `?plot_ate_lambda_simulation`
4. **Examples**: Run scripts in `examples/` directory

## 🎉 Summary

You now have:
- ✅ 4 new exported functions
- ✅ 3 example scripts
- ✅ 5 documentation files
- ✅ Complete simulation pipeline
- ✅ Publication-ready plots
- ✅ Easy customization
- ✅ Parallel processing support

**Start now**: `source("examples/simple_example.R")`

---

Created: 2026-01-19  
Purpose: Simplify lambda tuning simulations for TMLEbootstrap package  
Status: Complete and ready to use
