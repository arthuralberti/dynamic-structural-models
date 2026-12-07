# Practicum 1: Continuous choices
using CSV, DataFrames

data = CSV.read("ContinuousChoices_simulated.csv",DataFrame)
g = data.consumption_growth
R = data.gross_return
z = data.instrument

# Exercise 1: inspect the estimation-ready data.
# Report the sample size and means, then plot z against g.

# Exercise 2: construct the model objects -- equations (3)-(5).
# Code M(theta), e(theta), the two sample moments, and Q(theta).
# Evaluate them at theta = [0.95,1.0].

# Exercise 3: estimate beta and gamma -- equation (5).
# Minimize Q(theta) from [0.95,1.0] and report the fitted moments.

# Exercise 4: interpret the estimates -- equation (6).
# Plot the fitted SDF against g and evaluate it at g = 0.98, 1, and 1.02.

# ------------------------------------------------------------------
# IF TIME ALLOWS: FROM ONE-STEP TO COMPLETE GMM
z2 = data.instrument_2

# Additional 1: one-step GMM -- equations (7)-(9).
# Construct Z, the observation-level moments, their means, and Q(theta;I).
# Estimate theta and report all three fitted moments.

# Additional 2: two-step GMM -- equations (10)-(11).
# Center the first-step moment observations, calculate S1 and W2, and re-estimate.

# Additional 3: inference and the J-test -- equations (12)-(14).
# Approximate D numerically, form the sandwich covariance, and calculate J.
