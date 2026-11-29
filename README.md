
# ggslayer

<!-- badges: start -->
<!-- badges: end -->

The goal of ggslayer is to save ggplots in layers, so that you can show them one at a time in a presentation

## Installation

You can install the development version of ggslayer like so:

``` r
pak::pak("lucas-castillo/ggslayer")
```
or 
```r
remotes::install_github("lucas-castillo/ggslayer")
```

## Example

The `ggslay` function saves a plot layer by layer in the specified folder. 
For example, save `folder-name/1.png` and `folder-name/2.png`, which are two plots 
with or without the scatterplot (so you can discuss axes before showing data). 
``` r
library(ggplot2)
library(ggslayer)
p = ggplot(df) + geom_point(aes(x, y))
ggslayer::ggslay(p = p, folder = "folder-name", ext = ".png")
```

