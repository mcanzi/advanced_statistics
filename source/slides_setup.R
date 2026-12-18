source("glacier.R", local = environment())

lecture_file <- sub("\\..*$", ".html", basename(knitr::current_input()))
lecture_count <- length(list.files(pattern = "^[0-9]{2}_.*\\.qmd$"))
lecture_label <- sprintf('"Lecture %d of %d"', as.integer(substr(lecture_file, 1, 2)), lecture_count)
slides_url <- paste0("https://mcanzi.de/advanced_statistics/", lecture_file)

qr_uri <- ""
if (requireNamespace("qrcode", quietly = TRUE)) {
  qr_file <- tempfile(fileext = ".svg")
  qrcode::generate_svg(qrcode::qr_code(slides_url), filename = qr_file,
                       foreground = qr_dark, background = qr_light, show = FALSE)
  qr_uri <- xfun::base64_uri(qr_file)
}
qr_css <- if (nzchar(qr_uri)) sprintf('url("%s")', qr_uri) else "none"
