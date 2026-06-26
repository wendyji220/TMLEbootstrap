# Quick Reference: Lambda Simulation Functions

## 🚀 Fastest Way to Get Started

```r
library(TMLEbootstrap)

# ATE
results <- plot_ate_lambda_simulation()
print(results$plot_width)

# Density
results <- plot_density_lambda_simulation()
print(results$plot_width)
```

## 📁 Files Created

### Core Functions
- **`R/simulations.R`** - Main simulation functions

### Examples
- **`examples/simple_example.R`** - One-line examples (START HERE!)
- **`examples/quick_demo.R`** - Interactive demo
- **`examples/lambda_simulation_examples.R`** - Comprehensive examples
- **`examples/README.md`** - Parameter documentation

### Documentation
- **`SIMULATION_GUIDE.md`** - Complete guide
- **`NEW_FEATURES.md`** - Feature overview
- **`QUICK_REFERENCE.md`** - This file

## 🔧 Four Main Functions

### 1. `simulate_ate_data(n_sim, a1, a2, b1)`
Generate ATE simulation data

```r
data <- simulate_ate_data(n_sim = 200, a1 = 1, a2 = 0.1, b1 = 3)
# Returns: list(Y, A, W, X_matrix, all_df)
```

### 2. `simulate_density_data(n_sim, n_mode)`
Generate density simulation data

```r
data <- simulate_density_data(n_sim = 500, n_mode = 2)
# Returns: list(x, f_d, f_dsquare)
```

### 3. `plot_ate_lambda_simulation(...)`
Complete ATE pipeline

```r
results <- plot_ate_lambda_simulation(
  n_sim = 200,
  n_bootstrap = 200,
  n_lambda = 10,
  family_y = "gaussian"
)
```

### 4. `plot_density_lambda_simulation(...)`
Complete density pipeline

```r
results <- plot_density_lambda_simulation(
  n_sim = 500,
  n_mode = 2,
  n_bootstrap = 200,
  bin_width = 0.5
)
```

## 📊 What You Get

Both pipeline functions return:

```r
$plot_width         # ggplot: CI width vs lambda
$plot_CI            # ggplot: CI bounds vs log(lambda)
$lambda_plateau     # Recommended lambda
$df_lambda_width    # Data frame with results
$df_Psi             # Parameter estimates
$tuner              # Full tuning object
$data               # Simulated data
```

## 🎯 Common Use Cases

### Quick Test
```r
# Fast version for testing
results <- plot_ate_lambda_simulation(
  n_sim = 100,
  n_bootstrap = 50,
  n_lambda = 5
)
```

### Publication Quality
```r
# More samples for final analysis
results <- plot_ate_lambda_simulation(
  n_sim = 500,
  n_bootstrap = 500,
  n_lambda = 20
)
ggsave("figure.pdf", results$plot_width, width = 8, height = 6)
```

### Parallel Processing
```r
library(doParallel)
registerDoParallel(cores = 4)

results <- plot_ate_lambda_simulation(
  n_bootstrap = 500,
  to_parallel = TRUE
)
```

### Custom Lambda Range
```r
results <- plot_ate_lambda_simulation(
  lambda_min = -4,    # 10^-4
  lambda_max = 1,     # 10^1
  n_lambda = 15
)
```

## 🎨 Customizing Plots

```r
results <- plot_ate_lambda_simulation()

# Customize width plot
results$plot_width + 
  labs(title = "My Title") +
  theme_bw()

# Customize CI plot
results$plot_CI +
  theme_minimal() +
  scale_color_brewer(palette = "Set1")

# Save
ggsave("my_plot.pdf", width = 8, height = 6)
```

## 📈 Accessing Results

```r
results <- plot_ate_lambda_simulation()

# Optimal lambda
results$lambda_plateau

# All estimates
print(results$df_Psi)

# Width data
print(results$df_lambda_width)

# Estimate at specific lambda
lambda_target <- 0.01
idx <- which.min(abs(results$df_Psi$lambda - lambda_target))
results$df_Psi$Psi[idx]
```

## ⚡ Performance Tips

| Setting | Fast | Balanced | High Quality |
|---------|------|----------|--------------|
| `n_sim` | 100 | 200 | 500 |
| `n_bootstrap` | 50 | 200 | 500 |
| `n_lambda` | 5 | 10 | 20 |
| Time | ~30s | ~2min | ~10min |

## 🐛 Troubleshooting

| Problem | Solution |
|---------|----------|
| Too slow | Reduce `n_bootstrap` and `n_lambda` |
| Need truncnorm | `install.packages("truncnorm")` |
| Memory issues | Reduce `n_sim` |
| Want faster | Use `to_parallel = TRUE` |

## 📚 Learn More

1. **Start**: `source("examples/simple_example.R")`
2. **Learn**: Read `SIMULATION_GUIDE.md`
3. **Explore**: Try `examples/lambda_simulation_examples.R`
4. **Reference**: See `examples/README.md`

## 💡 Key Parameters

### ATE Simulation
- `n_sim`: Sample size (default: 200)
- `n_bootstrap`: Bootstrap samples (default: 200)
- `n_lambda`: Lambda values to test (default: 10)
- `family_y`: "gaussian" or "binomial"
- `a1`, `a2`, `b1`: Data generation parameters

### Density Simulation
- `n_sim`: Sample size (default: 500)
- `n_mode`: Number of mixture modes (default: 2)
- `n_bootstrap`: Bootstrap samples (default: 200)
- `bin_width`: Density bin width (default: 0.5)
- `epsilon_step`: TMLE step size (default: 0.01)

## 🔍 Understanding Output

### Width Plot
- Shows CI width vs lambda (log scale)
- Look for plateau (where width stabilizes)
- Plateau suggests good bias-variance tradeoff

### CI Plot  
- Shows CI bounds vs log(lambda)
- Points = parameter estimates
- Error bars = confidence intervals
- Dashed line = true value (if known)

## 📞 Getting Help

```r
# Function help
?plot_ate_lambda_simulation
?plot_density_lambda_simulation
?simulate_ate_data
?simulate_density_data

# Examples
source("examples/simple_example.R")
source("examples/quick_demo.R")

# Documentation
# See SIMULATION_GUIDE.md
```

## ✅ Checklist

- [ ] Install truncnorm: `install.packages("truncnorm")`
- [ ] Load package: `library(TMLEbootstrap)`
- [ ] Try simple example: `source("examples/simple_example.R")`
- [ ] Run your own: `results <- plot_ate_lambda_simulation()`
- [ ] View plots: `print(results$plot_width)`
- [ ] Save results: `ggsave("plot.pdf", results$plot_width)`

---

**Ready to start?** Run: `source("examples/simple_example.R")`
