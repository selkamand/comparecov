
<!-- README.md is generated from README.Rmd. Please edit that file -->

# comparecov

<!-- badges: start -->

![GitHub Issues or Pull
Requests](https://img.shields.io/github/issues-closed/selkamand/comparecov)
[![code
size](https://img.shields.io/github/languages/code-size/selkamand/comparecov.svg)](https://github.com/selkamand/comparecov)
![GitHub last
commit](https://img.shields.io/github/last-commit/selkamand/comparecov)
<!-- badges: end -->

**comparecov** compares how the observed breadth and depth of coverage
of a short read genome alignment relates to the theoretical expectation
assuming reads were randomly sampled from the reference genome.

Primarily designed for use in the micrite-sleuth pipeline, to identify
cases where suspected microbial reads actually represent
host-contamination, and therefore have substantially lower breadth of
coverage than expected.

## Installation

You can install the development version of comparecov like so:

``` r
if (!require("remotes"))
    install.packages("remotes")

remotes::install_github("selkamand/comparecov")
```

## Quick Start

``` r
library(comparecov)
```
