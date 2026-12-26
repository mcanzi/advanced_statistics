source("theme.R", local = environment())

acf_plot <- function(residuals, trajectories, unit) {
  acfs <- purrr::imap(residuals, \(r, name) dplyr::mutate(resid_acf(r, trajectories), model = name)) |>
    purrr::list_rbind() |>
    dplyr::mutate(model = forcats::fct_inorder(model))
  ggplot2::ggplot(acfs, ggplot2::aes(x = lag, y = acf)) +
    ggplot2::geom_hline(yintercept = 0, colour = muted) +
    enter_by(acfs, "model", first = 1, \(shown, step) list(
      enter(ggplot2::geom_segment(ggplot2::aes(y = 0, xend = lag, yend = acf), shown, colour = kingfisher, linewidth = 1.1),
            "draw", step),
      enter(ggplot2::geom_point(data = shown, colour = kingfisher, size = 2.5), "pop", step,
            delay = 0.4 + 0.13 * shown$lag)
    )) +
    ggplot2::facet_wrap(~ model) +
    ggplot2::labs(x = sprintf("Lag (%s)", unit), y = "Autocorrelation")
}

accuracy_plot <- function(accuracies) {
  side_by_side <- ggplot2::position_dodge(width = 0.7)
  ggplot2::ggplot(accuracies, ggplot2::aes(x = model, y = accuracy, fill = data)) +
    enter_by(accuracies, "model", first = 1, \(shown, step) list(
      enter(ggplot2::geom_col(data = shown, position = side_by_side, width = 0.6), "grow", step),
      enter(ggplot2::geom_text(ggplot2::aes(label = round(accuracy, 2)), shown, position = side_by_side, vjust = -0.4,
                               colour = mist), step = step, delay = c(0.3, 0.43))
    )) +
    ggplot2::scale_fill_manual(values = c(pandan, kingfisher), limits = levels(accuracies$data)) +
    ggplot2::scale_y_continuous(limits = c(0, 1.1), breaks = seq(0, 1, 0.25)) +
    ggplot2::labs(x = NULL, y = "Accuracy", fill = NULL) +
    ggplot2::theme(legend.position = "right")
}

scree_plot <- function(observed, random) {
  eigenvalues <- tibble::tibble(dimension = rep(seq_along(observed), 2), eigenvalue = c(observed, random),
                                data = rep(c("Observed", "Random data"), each = length(observed)))
  ggplot2::ggplot(eigenvalues, ggplot2::aes(x = dimension, y = eigenvalue, colour = data, shape = data)) +
    enter_by(eigenvalues, "data", first = 1, \(shown, step) list(
      enter(ggplot2::geom_line(data = shown, linewidth = 1), "draw", step, duration = 1.4),
      enter(ggplot2::geom_point(data = shown, size = 3), "pop", step)
    )) +
    ggplot2::scale_colour_manual(values = c(Observed = kingfisher, `Random data` = pandan)) +
    ggplot2::scale_shape_manual(values = c(Observed = 16, `Random data` = 17)) +
    ggplot2::scale_x_continuous(breaks = seq_along(observed)) +
    ggplot2::labs(x = "Dimension", y = "Eigenvalue", colour = NULL, shape = NULL) +
    ggplot2::theme(legend.position = "right")
}

heat_map <- function(cells, largest, high = pandan, text_size = plot_text_size) {
  cells <- dplyr::mutate(cells, delay = 1.6 * (dplyr::row_number() - 1) / dplyr::n())
  labelled <- dplyr::filter(cells, label != "")
  ggplot2::ggplot(cells, ggplot2::aes(x = column, y = row)) +
    enter(ggplot2::geom_tile(ggplot2::aes(fill = value > 0, alpha = abs(value)), colour = floor_col), delay = cells$delay) +
    enter(ggplot2::geom_text(ggplot2::aes(label = label), labelled, size = text_size / ggplot2::.pt, colour = mist),
          delay = labelled$delay) +
    ggplot2::scale_fill_manual(values = c(`FALSE` = kingfisher, `TRUE` = high), guide = "none") +
    ggplot2::scale_alpha(range = c(0, 0.44), limits = c(0, largest), guide = "none") +
    ggplot2::labs(x = NULL, y = NULL) +
    ggplot2::theme(panel.grid = ggplot2::element_blank())
}
