## Release summary

This is a major release (8.0.0). It contains breaking changes, listed in
NEWS.md; the ones most likely to affect users are:

- The minimum ggplot2 version is raised to 4.0.0, for its theme palettes and
  geom defaults.
- Themes now set their own palettes as the defaults for discrete scales, so
  plots that used a theme without its matching scale change color. A scale
  added to the plot still takes precedence.
- `theme_economist()` and its palettes and scales return to the classic
  Economist style they drew before 7.0.0; the 2017 and 2024 styles are
  available as new functions.
- `theme_wsj()` and `wsj_pal()` are redesigned to match the Wall Street
  Journal's charts of 2010-2014.
- `theme_stata()` and the Stata palettes default to the `"stcolor"` scheme,
  as announced in 7.0.0.
- Arguments and functions deprecated in 2.0.0, 4.2.0 and 5.0.0 are now
  defunct.

## R CMD check results

0 errors | 0 warnings | 0 notes

- Local: macOS Tahoe 26.7.2 (aarch64), R 4.6.1, `R CMD check --as-cran`
  with the remote incoming checks and the PDF manual, with ggplot2 4.0.5 and
  S7 1.0.1.
- GitHub Actions: macOS and Windows (R release), Ubuntu (R-devel, release,
  oldrel-1).
- win-builder: R-devel (2026-12-16 r91107 ucrt).

## Reverse dependencies

I checked all 133 reverse dependencies (CRAN and Bioconductor) with
revdepcheck on macOS, comparing ggthemes 7.0.0 with 8.0.0, and the 116 CRAN
reverse dependencies (Depends, Imports, LinkingTo and Suggests) with
r-devel/recheck on Linux. Neither found a new problem.

- UnalR, extraSuperpower and fitbitScraper fail R CMD check with an ERROR,
  and Eagle and RcmdrPlugin.KMggplot2 warn at installation, with both 7.0.0
  and 8.0.0.
- 12 packages couldn't be checked on macOS because of missing system
  libraries or a timeout; the Linux check covered all but destiny, a
  Bioconductor package whose dependencies failed to install.
