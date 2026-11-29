

#' ggslay
#'
#' @param p Last plot
#' @param folder folder name where to save to
#' @param ext extension (e.g. "png", "jpeg", etc.)
#' @param ... parameters to send to ggsave
#'
#' @returns No returns. Saves N+1 plots in folder, where N is number of layers
#' @export
#'
ggslay <- function(p = ggplot2::get_last_plot(), folder, ext="png", ...) {
  plots <- list()
  p.copy <- p
  layers <- p.copy@layers
  n_layers <- length(layers)
  plots[[1]] <- p.copy
  for (l in n_layers:1){
    layers[l] <- NULL
    p.copy@layers <- layers
    plots[[n_layers - l + 2]] <- p.copy
  }

  plots <- patchwork::align_patches(plots)

  for (i in 1:length(plots)){
    ggplot2::ggsave(
      plot = plots[[i]],
      filename = paste(folder, "/", n_layers - i + 2, ".", ext, sep=""),
      ...
    )
  }

}
