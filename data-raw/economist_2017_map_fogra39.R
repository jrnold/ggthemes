# Convert every colour of the 2017 maps styleguide (pp.2-7, 10-11) from the CMYK
# the guide specifies to sRGB, through ISO Coated v2 (FOGRA39), and print the
# `swatches:` and `sequential:` records for
# data-raw/theme-data/economist_2017_map.yml.
#
# The conversion, and the reason for FOGRA39, are those of
# data-raw/economist_2017_fogra39.R: the maps guide is the same family of
# documents, with the same unprofiled DeviceCMYK colours. Relative colorimetric
# with black-point compensation; out-of-gamut channels are clipped.
#
# CMYK values are read from the guide's own page content, not its printed
# labels, which round some of them: the grey palette's second swatch is drawn
# as C6.4 K12 and labelled C6 K12.
#
# Requires LittleCMS's `transicc` (Homebrew: little-cms2) and the ECI profile
# ISOcoated_v2_eci.icc (see economist_2017_fogra39.R).
#
# Usage: Rscript data-raw/economist_2017_map_fogra39.R PATH/TO/ISOcoated_v2_eci.icc

profile <- commandArgs(trailingOnly = TRUE)[1]
stopifnot(!is.na(profile), file.exists(profile))
stopifnot(unname(tools::md5sum(profile)) == "bda07efcacf5377e91edacb0454ea7e5")

# Single colours: name, group, CMYK in percent, and the page they come from.
swatches <- read.table(
  header = TRUE,
  stringsAsFactors = FALSE,
  text = '
name              group         c     m     y     k    page
"sea"             standard      8     0     0     0    4
"land"            standard      12    7     15    5    4
"land text"       standard      40    30    45    25   4
"sea text"        standard      67    0     18    0    4
"river text"      standard      82    0     18    8    4
"focus 1.1"       focus_green   38    3     25    0    4
"focus 1.2"       focus_green   50    4     33    0    4
"focus 1.3"       focus_green   63.5  14.5  44    12.5 4
"focus 1.4"       focus_green   77    25    55    25   4
"focus 1 text"    focus_green   80    25    50    50   4
"focus 2.1"       focus_orange  7     18    42    0    4
"focus 2.2"       focus_orange  9.6   24    56    0    4
"focus 2.3"       focus_orange  12    30    70    0    4
"focus 2.4"       focus_orange  6     40    100   0    4
"focus 2 text 1"  focus_orange  0     50    90    15   4
"focus 2 text 2"  focus_orange  0     70    90    35   4
"focus 3.1"       focus_red     0     22    20    3    4
"focus 3.2"       focus_red     0     35    35    5    4
"focus 3.3"       focus_red     0     50    42.5  22.5 4
"focus 3.4"       focus_red     0     65    50    40   4
"focus 3 text 1"  focus_red     12    80    60    0    4
"focus 3 text 2"  focus_red     0     70    50    60   4
"blue"            highlight     90    50    15    5    4
"orange"          highlight     6     40    100   0    4
"red"             highlight     12    80    60    0    4
"lime"            highlight     32.8  13.3  95.3  1.6  4
"purple"          highlight     40    70    30    6    4
"green"           highlight     70    0     45    0    4
"data land"       data_map      12    7     15    5    4
"data focus"      data_map      8.4   4.9   10.5  3.5  4
"white land"      white_map     8.4   4.9   10.5  3.5  4
"white focus 1"   white_map     12    7     15    5    4
"white focus 2"   white_map     16    10    20    7    4
"grey 1"          grey          4     0     0     8    4
"grey 2"          grey          6.4   0     0     12   4
"grey 3"          grey          15    0     0     25   4
"grey 4"          grey          30    0     0     50   4
"grey 5"          grey          20    0     0     80   4
"black 25"        black         0     0     0     25   4
"black 50"        black         0     0     0     50   4
"black 75"        black         0     0     0     75   4
"black 100"       black         0     0     0     100  4
"street background"           street  8.4   4.9   10.5  3.5  10
"street background highlight" street  12    7     15    5    10
"street detail 1"             street  16    10    20    7    10
"street detail 2"             street  20    15    22.5  12.5 10
"street border"               street  0     70    50    60   10
"locator land"                locator 6.4   0     0     12   7
"locator focus"               locator 15    0     0     25   7
"locator box"                 locator 30    0     0     50   7
"coastline"                   line    24    18    27    15   11
"lake fill"                   line    12    0     0     0    3
"disputed border"             line    20    0     0     80   3
"naval boundary"              line    82    0     18    8    3
'
)

# Colour scales (p.5), six steps, lightest first. The stone ramp's fifth step is
# the land text colour, and its sixth is a darker stone; the green ramp's last
# is a darker teal (pp.5-6).
ramps <- list(
  red = "3.6 24 18 0 | 5.7 38 28.5 0 | 7.8 52 39 0 | 9.9 66 49.5 0 | 12 80 60 0 | 0 90 70 40",
  blue = "27 15 4.5 1.5 | 42.8 23.8 7.1 2.4 | 58.5 32.5 9.8 3.3 | 74.2 41.3 12.4 4.1 | 90 50 15 5 | 100 15 0 70",
  purple = "12 21 9 1.8 | 19 33.3 14.3 2.9 | 26 45.5 19.5 3.9 | 33 57.7 24.7 4.9 | 40 70 30 6 | 60 100 50 10",
  yellow = "1.8 12 30 0 | 2.9 19 47.5 0 | 3.9 26 65 0 | 4.9 33 82.5 0 | 6 40 100 0 | 6 59 100 0",
  green = "25.5 0 9 6 | 40.4 0 14.3 9.5 | 55.3 0 19.5 13 | 70.1 0 24.7 16.5 | 85 0 30 20 | 87.4 37.7 45.1 29.1",
  stone = "11.4 9 12.9 7.8 | 18.6 14.3 20.9 12.1 | 25.7 19.5 29 16.4 | 32.9 24.7 37 20.7 | 40 30 45 25 | 56.8 47.1 56.3 43.5", # nolint: line_length_linter.
  yellow_blue = "4.8 12 28 0 | 19.9 6 24 2.5 | 35 0 20 5 | 62.5 25 17.5 5 | 90 50 15 5 | 100 10 0 60",
  green_purple = "37.1 0 18.2 0 | 38.5 12.5 19.1 3 | 40 25 20 6 | 40 47.5 25 6 | 40 70 30 6 | 60 100 50 10"
)

to_srgb <- function(cmyk) {
  input <- do.call(paste, cmyk[c("c", "m", "y", "k")])
  out <- system2(
    "transicc",
    c("-i", shQuote(profile), "-o", "'*sRGB'", "-t", "1", "-b", "-n"),
    input = input,
    stdout = TRUE,
    stderr = FALSE
  )
  out <- grep("^\\s*-?[0-9.]+\\s+-?[0-9.]+\\s+-?[0-9.]+\\s*$", out, value = TRUE)
  stopifnot(length(out) == nrow(cmyk))
  rgb <- do.call(rbind, lapply(strsplit(trimws(out), "\\s+"), as.numeric))
  rgb <- pmin(pmax(round(rgb), 0), 255)
  grDevices::rgb(rgb[, 1], rgb[, 2], rgb[, 3], maxColorValue = 255)
}

swatches$value <- to_srgb(swatches)
cat("swatches:\n")
cat(
  sprintf(
    '- {name: "%s", group: "%s", "c": %s, "m": %s, "y": %s, "k": %s, page: %s, value: \'%s\'}\n',
    swatches$name,
    swatches$group,
    swatches$c,
    swatches$m,
    swatches$y,
    swatches$k,
    swatches$page,
    swatches$value
  ),
  sep = ""
)

cat("sequential:\n")
for (hue in names(ramps)) {
  steps <- strsplit(strsplit(ramps[[hue]], " \\| ")[[1]], " ")
  cmyk <- as.data.frame(do.call(rbind, lapply(steps, as.numeric)))
  names(cmyk) <- c("c", "m", "y", "k")
  cmyk$value <- to_srgb(cmyk)
  cat(sprintf("  %s:\n", hue))
  cat(
    sprintf(
      "  - {\"c\": %s, \"m\": %s, \"y\": %s, \"k\": %s, value: '%s'}\n",
      cmyk$c,
      cmyk$m,
      cmyk$y,
      cmyk$k,
      cmyk$value
    ),
    sep = ""
  )
}
