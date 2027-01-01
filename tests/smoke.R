# Fails when a documented package doesn't load or when seeded results change.
packages <- c("Rserve", "MASS", "car", "caret", "dplyr", "ggplot2", "glmnet",
  "lars", "leaps", "lme4", "lmerTest", "locfit", "lpSolve", "mclust", "nnet", "plyr",
  "randomForest", "tree", "tseries", "vegan", "visreg", "zoo")
for (p in packages) {
  suppressPackageStartupMessages(library(p, character.only = TRUE))
  cat(sprintf("%-13s %s\n", p, packageVersion(p)))
}

# Problems are generated from a seed, so the same seed has to give the same numbers.
set.seed(42)
stopifnot(identical(sample(10), c(1L, 5L, 10L, 8L, 2L, 4L, 6L, 9L, 7L, 3L)))
set.seed(42)
stopifnot(all.equal(rnorm(3), c(1.37095845, -0.56469817, 0.36312841), tolerance = 1e-7))
cat(R.version.string, "OK\n")
