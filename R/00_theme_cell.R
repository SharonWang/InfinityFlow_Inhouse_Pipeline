#' Cell-style plotting theme
#'
#' @description Apply the supplied classic theme with centered titles, dark axis
#'   text, bold x-axis and facet labels, and a title-free legend above the plot.
#' @param base_size Positive finite numeric scalar. Base text size in points;
#'   default 14. Title size is base_size + 1; subtitle size is base_size - 1.
#' @return A ggplot2 theme object that can be added to a ggplot. No files are
#'   written and no global theme settings are modified.
#' @examples
#' ggplot2::ggplot(mtcars, ggplot2::aes(wt, mpg)) +
#'   ggplot2::geom_point() + theme_cell()
theme_cell <- function(base_size = 14) {
    if (!requireNamespace("ggplot2", quietly = TRUE)) stop("The ggplot2 package is required.")
    stopifnot(is.numeric(base_size), length(base_size) == 1L,
              is.finite(base_size), base_size > 0)
    ggplot2::theme_classic(base_size = base_size) +
        ggplot2::theme(
            plot.title = ggplot2::element_text(face = "bold", hjust = 0.5, size = base_size + 1),
            plot.subtitle = ggplot2::element_text(hjust = 0.5, size = base_size - 1),
            axis.text = ggplot2::element_text(colour = "#333333"),
            axis.title = ggplot2::element_text(colour = "#333333"),
            axis.text.x = ggplot2::element_text(face = "bold"),
            axis.line = ggplot2::element_line(linewidth = 0.5),
            strip.background = ggplot2::element_blank(),
            strip.text = ggplot2::element_text(face = "bold"),
            legend.position = "top",
            legend.title = ggplot2::element_blank()
        )
}
