# vdiffr is listed in Suggests (#124), so visual tests are skipped when it is
# not installed. That silence is dangerous on CI, where a missing vdiffr would
# drop visual coverage to zero without failing anything. Setting
# VDIFFR_RUN_TESTS="true" turns a missing vdiffr into an error instead; the
# R-CMD-check workflow sets it on the stable version of R only.
#
# Visual tests still skip on CRAN, via the `cran = FALSE` default of the
# `testthat::expect_snapshot_file()` that vdiffr delegates to.

if (requireNamespace("vdiffr", quietly = TRUE)) {
  # A grob placed at 1npc of a gtable cell spanning every row lands a
  # floating-point residue (~1e-14) off the device edge, and svglite writes that
  # residue in full. Its value differs between macOS, Linux and Windows, so a
  # baseline recorded on one fails on the others. Snap such coordinates to zero.
  write_svg_stable <- function(plot, file, title = "") {
    vdiffr::write_svg(plot, file, title)
    svg <- readLines(file, warn = FALSE)
    svg <- gsub("(['\"])-?0\\.0{6,}[0-9]*(['\"])", "\\10.00\\2", svg)
    writeLines(svg, file)
  }
  expect_doppelganger <- function(title, fig, ..., writer = write_svg_stable) {
    vdiffr::expect_doppelganger(title, fig, ..., writer = writer)
  }
} else {
  # If vdiffr is not available and visual tests are explicitly required, raise
  # an error rather than quietly losing the coverage.
  if (identical(Sys.getenv("VDIFFR_RUN_TESTS"), "true")) {
    rlang::abort("vdiffr is not installed")
  }

  expect_doppelganger <- function(...) testthat::skip("vdiffr is not installed.")
}
