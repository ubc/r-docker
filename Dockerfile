# Debian 13 ships R 4.5.0 and prebuilt R packages (r-cran-*) that get security
# updates through apt. Only what Debian doesn't package is built from source, in a
# separate stage, so that the compilers stay out of the final image.
FROM debian:trixie-slim AS base

FROM base AS build

# tree, lars and visreg aren't in Debian. The dated snapshot pins their versions.
RUN apt-get update && \
    apt-get install -y --no-install-recommends ca-certificates r-base-dev r-recommended && \
    Rscript -e 'options(warn = 2); \
      install.packages(c("tree", "lars", "visreg"), \
        lib = "/usr/local/lib/R/site-library", \
        repos = "https://packagemanager.posit.co/cran/2025-02-07")'

FROM base

LABEL maintainer="pan.luo@ubc.ca"

# The second group used to be installed as dependencies of other packages. They are
# listed so that R code relying on them keeps working.
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
      ca-certificates \
      r-base-core \
      r-recommended \
      r-cran-rserve \
      r-cran-car \
      r-cran-dplyr \
      r-cran-ggplot2 \
      r-cran-glmnet \
      r-cran-leaps \
      r-cran-lmertest \
      r-cran-locfit \
      r-cran-lpsolve \
      r-cran-mclust \
      r-cran-nnet \
      r-cran-randomforest \
      r-cran-tseries \
      r-cran-vegan \
      r-cran-zoo \
      \
      r-cran-assertthat \
      r-cran-bslib \
      r-cran-caret \
      r-cran-doparallel \
      r-cran-fontawesome \
      r-cran-gtools \
      r-cran-markdown \
      r-cran-plyr \
      r-cran-sp \
      r-cran-tinytex \
      && \
    rm -rf /var/lib/apt/lists/*

COPY --from=build /usr/local/lib/R/site-library /usr/local/lib/R/site-library

VOLUME /localdata

COPY docker-entrypoint.sh /docker-entrypoint.sh

EXPOSE 6311

ENTRYPOINT ["/docker-entrypoint.sh"]

CMD ["R", "-e", "Rserve::run.Rserve(remote=TRUE, auth=FALSE, daemon=FALSE)"]
