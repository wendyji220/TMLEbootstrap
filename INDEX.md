# 📚 Documentation Index: Lambda Simulation Functions

## 🎯 Where to Start

**New to this?** → Read `START_HERE.md`

**Need quick reference?** → Read `QUICK_REFERENCE.md`

**Want complete guide?** → Read `SIMULATION_GUIDE.md`

## 📁 File Organization

### 🚀 Getting Started (Read These First)
1. **`START_HERE.md`** ⭐
   - 30-second quick start
   - Basic examples
   - Common customizations
   - **Start here if you're new!**

2. **`QUICK_REFERENCE.md`**
   - Function signatures
   - Common use cases
   - Parameter tables
   - Troubleshooting
   - **Use as a cheat sheet**

### 📖 Detailed Documentation
3. **`SIMULATION_GUIDE.md`**
   - Complete usage guide
   - Multiple examples
   - Tips and best practices
   - Understanding output
   - **Read for deep understanding**

4. **`NEW_FEATURES.md`**
   - What's new
   - Feature overview
   - Comparison with old workflow
   - Integration details
   - **Read to understand what was added**

5. **`SUMMARY.md`**
   - Complete summary
   - All files created
   - Example workflows
   - Customization examples
   - **Read for comprehensive overview**

### 💻 Code Files

#### Core Implementation
- **`R/simulations.R`**
  - Main simulation functions
  - 4 exported functions
  - Full documentation

#### Example Scripts
- **`examples/simple_example.R`** ⭐
  - Minimal one-line examples
  - **Run this first!**

- **`examples/quick_demo.R`**
  - Interactive demonstration
  - Reduced parameters for speed
  - Option to save plots

- **`examples/lambda_simulation_examples.R`**
  - 6 comprehensive examples
  - Covers all features
  - Advanced usage patterns

- **`examples/README.md`**
  - Parameter documentation
  - Quick reference for examples
  - Tips and tricks

## 🗺️ Navigation Guide

### By Goal

#### "I want to run a quick test"
1. Run: `source("examples/simple_example.R")`
2. Done!

#### "I want to understand what this does"
1. Read: `START_HERE.md`
2. Read: `QUICK_REFERENCE.md`
3. Run: `source("examples/simple_example.R")`

#### "I want to use this for my research"
1. Read: `START_HERE.md`
2. Read: `SIMULATION_GUIDE.md`
3. Try: `examples/lambda_simulation_examples.R`
4. Customize: Modify parameters for your needs

#### "I want to understand the implementation"
1. Read: `NEW_FEATURES.md`
2. Read: `R/simulations.R`
3. Compare: Original test files in `tests/testthat/`

#### "I need a quick reference"
→ Use: `QUICK_REFERENCE.md`

### By Experience Level

#### Beginner
1. `START_HERE.md`
2. `examples/simple_example.R`
3. `QUICK_REFERENCE.md`

#### Intermediate
1. `QUICK_REFERENCE.md`
2. `SIMULATION_GUIDE.md`
3. `examples/lambda_simulation_examples.R`

#### Advanced
1. `NEW_FEATURES.md`
2. `R/simulations.R`
3. `R/tuneHyperparam.R`

### By Task

#### Running Simulations
- Quick test: `examples/simple_example.R`
- Interactive: `examples/quick_demo.R`
- Advanced: `examples/lambda_simulation_examples.R`

#### Understanding Functions
- Overview: `QUICK_REFERENCE.md`
- Details: `SIMULATION_GUIDE.md`
- Code: `R/simulations.R`

#### Customizing
- Parameters: `examples/README.md`
- Examples: `SIMULATION_GUIDE.md`
- Advanced: `examples/lambda_simulation_examples.R`

#### Troubleshooting
- Quick fixes: `QUICK_REFERENCE.md`
- Detailed help: `SIMULATION_GUIDE.md`
- Function help: `?plot_ate_lambda_simulation`

## 📊 File Sizes & Content

| File | Lines | Purpose |
|------|-------|---------|
| `R/simulations.R` | 374 | Core functions |
| `examples/simple_example.R` | 62 | Minimal examples |
| `examples/quick_demo.R` | 124 | Interactive demo |
| `examples/lambda_simulation_examples.R` | 252 | Comprehensive examples |
| `START_HERE.md` | 280 | Quick start guide |
| `QUICK_REFERENCE.md` | 350 | Reference card |
| `SIMULATION_GUIDE.md` | 520 | Complete guide |
| `NEW_FEATURES.md` | 380 | Feature overview |
| `SUMMARY.md` | 580 | Detailed summary |

## 🎓 Learning Path

### Path 1: Fast Track (30 minutes)
1. Read: `START_HERE.md` (5 min)
2. Run: `examples/simple_example.R` (5 min)
3. Read: `QUICK_REFERENCE.md` (10 min)
4. Try: Customize parameters (10 min)

### Path 2: Complete (2 hours)
1. Read: `START_HERE.md` (5 min)
2. Run: `examples/simple_example.R` (5 min)
3. Read: `QUICK_REFERENCE.md` (10 min)
4. Read: `SIMULATION_GUIDE.md` (30 min)
5. Run: `examples/quick_demo.R` (10 min)
6. Work through: `examples/lambda_simulation_examples.R` (60 min)

### Path 3: Deep Dive (4 hours)
1. Complete Path 2 (2 hours)
2. Read: `NEW_FEATURES.md` (30 min)
3. Read: `SUMMARY.md` (30 min)
4. Study: `R/simulations.R` (30 min)
5. Compare: Original test files (30 min)

## 🔍 Quick Lookup

### Functions
- **Data generation**: `simulate_ate_data()`, `simulate_density_data()`
- **Complete pipeline**: `plot_ate_lambda_simulation()`, `plot_density_lambda_simulation()`
- **Documentation**: `?plot_ate_lambda_simulation`

### Examples
- **Minimal**: `examples/simple_example.R`
- **Interactive**: `examples/quick_demo.R`
- **Comprehensive**: `examples/lambda_simulation_examples.R`

### Documentation
- **Quick start**: `START_HERE.md`
- **Reference**: `QUICK_REFERENCE.md`
- **Complete**: `SIMULATION_GUIDE.md`

## 📞 Getting Help

### Quick Questions
→ `QUICK_REFERENCE.md` (Troubleshooting section)

### Understanding Functions
→ `SIMULATION_GUIDE.md` (Understanding Output section)

### Implementation Details
→ `NEW_FEATURES.md` (Integration section)

### R Help System
```r
?plot_ate_lambda_simulation
?plot_density_lambda_simulation
?simulate_ate_data
?simulate_density_data
```

## ✅ Recommended Reading Order

### For First-Time Users
1. ⭐ `START_HERE.md`
2. ⭐ Run `examples/simple_example.R`
3. `QUICK_REFERENCE.md`
4. `SIMULATION_GUIDE.md`

### For Quick Reference
→ `QUICK_REFERENCE.md`

### For Complete Understanding
1. `START_HERE.md`
2. `QUICK_REFERENCE.md`
3. `SIMULATION_GUIDE.md`
4. `NEW_FEATURES.md`
5. `SUMMARY.md`

## 🎯 Common Tasks

| Task | File to Use |
|------|-------------|
| Run quick test | `examples/simple_example.R` |
| Learn basics | `START_HERE.md` |
| Look up parameters | `QUICK_REFERENCE.md` |
| Understand deeply | `SIMULATION_GUIDE.md` |
| See all features | `NEW_FEATURES.md` |
| Get overview | `SUMMARY.md` |
| Troubleshoot | `QUICK_REFERENCE.md` |
| Advanced examples | `examples/lambda_simulation_examples.R` |

## 📦 What's Included

### 4 Functions
1. `simulate_ate_data()`
2. `simulate_density_data()`
3. `plot_ate_lambda_simulation()`
4. `plot_density_lambda_simulation()`

### 3 Example Scripts
1. `simple_example.R`
2. `quick_demo.R`
3. `lambda_simulation_examples.R`

### 6 Documentation Files
1. `START_HERE.md`
2. `QUICK_REFERENCE.md`
3. `SIMULATION_GUIDE.md`
4. `NEW_FEATURES.md`
5. `SUMMARY.md`
6. `INDEX.md` (this file)

### Plus
- `examples/README.md`
- Updated `NAMESPACE`

## 🚀 Next Steps

**Ready to start?**

```r
# Option 1: Run example
source("examples/simple_example.R")

# Option 2: Direct function call
library(TMLEbootstrap)
results <- plot_ate_lambda_simulation()
print(results$plot_width)
```

**Want to learn more?**

Read `START_HERE.md` next!

---

**This index last updated**: 2026-01-19  
**Purpose**: Help navigate the lambda simulation documentation  
**Start here**: `START_HERE.md` ⭐
