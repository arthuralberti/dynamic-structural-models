# Practicum 1: Continuous choices
rm(list = ls())
data <- read.csv("2-exercises/0-input/01-praticum/ContinuousChoices_simulated.csv")
g <- data$consumption_growth
R <- data$gross_return
z <- data$instrument

# Exercise 1: inspect the estimation-ready data.
# Report the sample size and means, then plot z against g.

sample_size <- nrow(data)
mean_g <- mean(g)
mean_R <- mean(R)

cat(sprintf("Sample size: %d\n", sample_size))
cat(sprintf("Mean consumption growth: %.6f\n", mean_g))
cat(sprintf("Mean gross return: %.6f\n", mean_R))

g_centered <- g - 1
linear_fit <- lm(z ~ g_centered)
quadratic_fit <- lm(z ~ g_centered + I(g_centered^2))
g_grid <- seq(min(g), max(g), length.out = 200)
fit_grid <- data.frame(g_centered = g_grid - 1)

fit_colors <- c("#17466A", "#9B3A21")
fit_line_types <- c(1, 2)
x_ticks <- seq(0.92, 1.08, by = 0.02)
y_ticks <- -3:3

png("2-exercises/2-output/01-praticum/exercise-01-instrument-vs-growth.png",
    width = 7, height = 5, units = "in", res = 300)
par(family = "Helvetica", mar = c(4.2, 4.3, 1.2, 1.1))
plot(g, z,
     xlab = "consumption growth (g)", ylab = "instrument (z)",
     xlim = range(x_ticks), ylim = range(y_ticks), xaxs = "i", yaxs = "i",
     axes = FALSE, pch = 19, cex = 0.66, col = "#68768280")
axis(1, at = x_ticks, labels = sprintf("%.2f", x_ticks))
axis(2, at = y_ticks, las = 1)
lines(g_grid, predict(linear_fit, fit_grid),
      col = fit_colors[1], lty = fit_line_types[1], lwd = 2)
lines(g_grid, predict(quadratic_fit, fit_grid),
      col = fit_colors[2], lty = fit_line_types[2], lwd = 2)
invisible(dev.off())

# Exercise 2: construct the model objects -- equations (3)-(5).
# Code M(theta), e(theta), the two sample moments, and Q(theta).
# Evaluate them at theta = c(0.95,1).

M <- function(theta) {
  beta <- theta[1]
  gamma <- theta[2]
  beta * g^(-gamma)
}

e <- function(theta) {
  M(theta) * R - 1
}

sample_moments <- function(theta) {
  errors <- e(theta)
  c(mean_e = mean(errors), mean_ze = mean(z * errors))
}

Q <- function(theta) {
  moments <- sample_moments(theta)
  sum(moments^2)
}

theta_start <- c(beta = 0.95, gamma = 1)
moments_start <- sample_moments(theta_start)
Q_start <- Q(theta_start)

cat(sprintf("\nExercise 2 at beta = %.2f, gamma = %.0f\n",
            theta_start[1], theta_start[2]))
cat(sprintf("Mean of e: %.6f\n", moments_start["mean_e"]))
cat(sprintf("Mean of z * e: %.6f\n", moments_start["mean_ze"]))
cat(sprintf("Q: %.8f\n", Q_start))

# Exercise 3: estimate beta and gamma -- equation (5).
# Minimize Q(theta) from c(0.95,1) and report the fitted moments.

fit <- nlminb(start = theta_start, objective = Q,
              lower = c(beta = 0, gamma = 0),
              upper = c(beta = 1, gamma = Inf))
if (fit$convergence != 0) {
  stop("Exercise 3 optimization failed: ", fit$message)
}

theta_hat <- fit$par
moments_hat <- sample_moments(theta_hat)
Q_hat <- fit$objective

cat(sprintf("\nExercise 3\nbeta estimate: %.6f\ngamma estimate: %.6f\n",
            theta_hat["beta"], theta_hat["gamma"]))
cat(sprintf("Mean of e at the estimate: %.3e\n", moments_hat["mean_e"]))
cat(sprintf("Mean of z * e at the estimate: %.3e\n", moments_hat["mean_ze"]))
cat(sprintf("Q at the start: %.8f\nQ at the estimate: %.3e\n", Q_start, Q_hat))

# Exercise 4: interpret the estimates -- equation (6).
# Plot the fitted SDF against g and evaluate it at g = 0.98, 1, and 1.02.

sdf_at_growth <- function(growth) {
  theta_hat[["beta"]] * growth^(-theta_hat[["gamma"]])
}

growth_values <- c(0.98, 1.00, 1.02)
sdf_values <- sdf_at_growth(growth_values)
sdf_table <- data.frame(g = growth_values, M = sdf_values,
                        implied_return = 1 / sdf_values)

cat("\nExercise 4\n")
print(sdf_table, digits = 7, row.names = FALSE)

sdf_growth_ticks <- seq(0.92, 1.08, by = 0.02)
sdf_growth_grid <- seq(min(sdf_growth_ticks), max(sdf_growth_ticks), length.out = 200)
sdf_curve <- sdf_at_growth(sdf_growth_grid)
sdf_ticks <- seq(0.80, 1.20, by = 0.10)

png("2-exercises/2-output/01-praticum/exercise-04-sdf-vs-growth.png",
    width = 7, height = 5, units = "in", res = 300)
par(family = "Helvetica", mar = c(4.2, 4.3, 1.2, 1.1))
plot(sdf_growth_grid, sdf_curve,
     type = "l", col = "#17466A", lwd = 2,
     xlab = "consumption growth (g)", ylab = "stochastic discount factor",
     xlim = range(sdf_growth_ticks), ylim = range(sdf_ticks), xaxs = "i", yaxs = "i",
     axes = FALSE)
axis(1, at = sdf_growth_ticks, labels = sprintf("%.2f", sdf_growth_ticks))
axis(2, at = sdf_ticks, labels = sprintf("%.2f", sdf_ticks), las = 1)
points(growth_values, sdf_values, pch = 19, col = "#17466A")
invisible(dev.off())

# Beta sets the level at g = 1. Gamma controls how fast the SDF falls with g.
# The reciprocal gives a return under certainty for each fixed growth value.

# ------------------------------------------------------------------
# IF TIME ALLOWS: FROM ONE-STEP TO COMPLETE GMM

# Additional 1: one-step GMM -- equations (7)-(9).
# Construct Z, the observation-level moments, their means, and Q(theta;I).
# Estimate theta and report all three fitted moments.

z2 <- data$instrument_2
Z <- cbind(constant = 1, z = z, z2 = z2)

moment_observations <- function(theta) {
  Z * e(theta)
}

gmm_moments <- function(theta) {
  colMeans(moment_observations(theta))
}

gmm_objective <- function(theta, weight) {
  moments <- gmm_moments(theta)
  drop(crossprod(moments, weight %*% moments))
}

W1 <- diag(ncol(Z))
fit_one_step <- nlminb(start = theta_start, objective = gmm_objective,
                       weight = W1, lower = c(beta = 0, gamma = 0),
                       upper = c(beta = 1, gamma = Inf))
if (fit_one_step$convergence != 0) {
  stop("One-step GMM optimization failed: ", fit_one_step$message)
}

theta_one_step <- fit_one_step$par
moments_one_step <- gmm_moments(theta_one_step)
moment_dimensions <- dim(moment_observations(theta_one_step))
Q_one_step <- fit_one_step$objective

cat(sprintf("\nAdditional exercise 1: one-step GMM\nMoment matrix: %d x %d\n",
            moment_dimensions[1], moment_dimensions[2]))
cat(sprintf("beta estimate: %.6f\ngamma estimate: %.6f\n",
            theta_one_step[["beta"]], theta_one_step[["gamma"]]))
print(moments_one_step, digits = 7)
cat(sprintf("One-step objective: %.3e\n", Q_one_step))

# Additional 2: two-step GMM -- equations (10)-(11).
# Center the first-step moment observations, calculate S1 and W2, and re-estimate.

# Additional 3: inference and the J-test -- equations (12)-(14).
# Approximate D numerically, form the sandwich covariance, and calculate J.

