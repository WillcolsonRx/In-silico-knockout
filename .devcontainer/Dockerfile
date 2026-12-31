# R + scTenifoldKnk, preinstalled. Linux binaries via Posit Package Manager
# (fast install, no compiling packages from source).
FROM rocker/r-ver:4.4.2

RUN apt-get update && apt-get install -y --no-install-recommends \
    libcurl4-openssl-dev libssl-dev libxml2-dev libgit2-dev pandoc \
    && rm -rf /var/lib/apt/lists/*

RUN Rscript -e "options(repos = c(CRAN = 'https://packagemanager.posit.co/cran/__linux__/jammy/latest')); \
    install.packages(c('scTenifoldKnk', 'Matrix'))"
