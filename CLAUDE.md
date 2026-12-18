# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working
with code in this repository.

## Overview

ggthemes is an R package that provides extra themes, scales, and geoms
for ggplot2. It replicates the look of plots from various sources
including The Economist, FiveThirtyEight, Edward Tufte, Stephen Few,
Stata, Excel, Wall Street Journal, Tableau, and more.

## R package conventions

General R package practice is **not** documented here. The `r-lib`
skills (Posit, `posit-dev/skills`) are authoritative and take
precedence:

- **`r-package-development`** — devtools/roxygen2 workflow, test
  placement, documentation rules, `_pkgdown.yml` upkeep, and `NEWS.md`
  bullet style.
- **`testing-r-packages`** — testthat 3e structure, expectations,
  fixtures, snapshots, mocking, `withr` cleanup.
- **`cran-extrachecks`** — pre-submission checks beyond
  `devtools::check()`.
- **`lifecycle`**, **`cli`** — deprecation staging and console
  messaging.

This package is testthat edition 3 (`testthat (>= 3.2.0)`) and has a
`_pkgdown.yml`, so those skills apply as written. Where existing code
diverges from them, the skill is the target — follow it for new and
edited code.

Only project-specific facts live below.

## Development Commands

The `Makefile` is the entry point; prefer these over bare `Rscript`
calls, since several targets chain steps (`build` regenerates docs,
site, and data).

``` bash
make build   # Full build: docs, site, and data
make test    # devtools::check()
make release-check  # devtools::check(remote = TRUE, manual = TRUE) on HEAD
make recheck        # revdep check on GitHub Actions for the pushed branch
make docs    # devtools::document()
make setup   # prek install: git hooks for .pre-commit-config.yaml
make lint    # every prek hook (lint baseline), lintr included
make fix     # formatters and typos fixes
make hook HOOK=lintr  # one hook on every file
make style   # ./scripts/format (air)
make data    # Rebuild package data (see below)
make site    # pkgdown::build_site()
```

### Building Package Data

``` bash
# Rebuild package data from YAML/XML theme definitions
make data
# Or directly:
Rscript data-raw/build.R
```

`data/ggthemes_data.rda` is generated — never merge it. On a conflict,
resolve the `data-raw/` sources, re-run `Rscript data-raw/build.R`, and
stage the result.

### README

README.md is auto-generated from README.Rmd and must never be edited
directly (the first line of README.md says so).

``` bash
# Install first: the Rmd calls library(ggthemes), and knitr::knit() alone
# skips the github_document step and silently writes the error into README.md.
Rscript -e 'devtools::install(quick = TRUE, upgrade = FALSE)'
Rscript -e 'rmarkdown::render("README.Rmd", output_file = "README.md")'
```

Theme changes alter `man/figures/README-*.png`; commit the regenerated
figures.

## Commit Conventions

Update `NEWS.md` for any user-facing change as part of the commit that
makes it.

This project uses [Conventional
Commits](https://www.conventionalcommits.org/en/v1.0.0/) for commit
messages.

### Format

    <type>[optional scope]: <description>

    [optional body]

    [optional footer(s)]

### Types

- **feat**: A new feature
- **fix**: A bug fix
- **docs**: Documentation only changes
- **style**: Changes that don’t affect code meaning (formatting, missing
  semicolons, etc.)
- **refactor**: Code change that neither fixes a bug nor adds a feature
- **test**: Adding missing tests or correcting existing tests
- **chore**: Changes to build process or auxiliary tools

### Examples

    feat: add solarized dark theme variant
    fix: correct color palette for economist theme
    docs: update README with new theme examples
    test: add visual regression tests for tufte theme
    chore: update pkgdown configuration

## Releasing

Work through the checklist from `usethis::use_release_issue()`. On top
of it:

- Start with CRAN’s results for the released version
  ([`tools::CRAN_check_results()`](https://rdrr.io/r/tools/CRANtools.html),
  [`tools::CRAN_check_issues()`](https://rdrr.io/r/tools/CRANtools.html),
  and a `Deadline` in
  [`tools::CRAN_package_db()`](https://rdrr.io/r/tools/CRANtools.html)),
  and fix anything open first.
- Update ggplot2, S7, systemfonts and ragg to current CRAN before
  checking. ggplot2 ships S7 hotfixes between releases, and CRAN checks
  against the latest versions.
- `make release-check` must pass before submission: it fails on any
  NOTE. It adds the PDF manual (needs LaTeX) and CRAN’s incoming checks,
  which `make test` and `--as-cran` alone skip. It checks committed code
  only, from an export of `HEAD`, so commit first. A warning about the
  repository `NULL/src/contrib` in the incoming check comes from
  Bioconductor repositories R doesn’t resolve locally; it doesn’t affect
  a package whose dependencies are all on CRAN.
- Run `make recheck` for a reverse-dependency check on GitHub Actions
  (r-devel/recheck, a CRAN-like Linux container). It checks the packages
  a local macOS run can’t build (Fortran, Java, X11) and takes the load
  off this machine. Results are in the run’s summary and artifacts.
- Run `revdepcheck::revdep_check()` on the final code; run
  `revdepcheck::revdep_reset()` first if the code changed since the last
  run. `revdep/` is git- and build-ignored, but while a run is writing
  to it any in-place `R CMD build` (`make test`,
  `devtools::check_win_devel()`) can fail with “copying to build
  directory failed”. Build from an export of `HEAD` meanwhile, as
  `make release-check` does.
- Record every result (local, GitHub Actions, win-builder, revdeps) in
  `cran-comments.md` before submitting.

## Deprecation

Use `lifecycle`; never delete an exported function or argument outright,
since that breaks reverse dependencies at `R CMD check`. Deprecate and
forward instead (see
[`circlefill_shape_pal()`](https://jrnold.github.io/ggthemes/reference/circlefill_shape_pal.md)
in `R/shapes.R`).

- `deprecate_warn()` for something now ignored; `deprecate_soft()` for a
  default that will change later.
- `when` is the **forthcoming release version** the deprecation ships in
  — never the `.9000` dev version from `DESCRIPTION`. It is purely
  message text (lifecycle does no version comparison), so it must name a
  version a user can match to a NEWS heading. Writing a not-yet-released
  number is normal.
- A message promising a *future* change names a later version than
  `when`, so the announcement and the change never land in the same
  release.
- Deprecated args take `fill = deprecated()` + `if (is_present(fill))`,
  not a sentinel default.
- Test with `expect_snapshot()`, matching `test-shapes.R`. These skip on
  CRAN, so they only record under `devtools::test()`, not
  [`testthat::test_file()`](https://testthat.r-lib.org/reference/test_file.html).

## Architecture

### Code Organization

**R/**: Main source files organized by theme/functionality

- Each major theme has its own file (e.g., `economist.R`, `tufte.R`,
  `fivethirtyeight.R`)
- Each file typically contains:
  - Color palette function (e.g.,
    [`economist_pal()`](https://jrnold.github.io/ggthemes/reference/economist_pal.md))
  - Scale functions for both color/fill (e.g.,
    [`scale_color_economist()`](https://jrnold.github.io/ggthemes/reference/scale_economist.md),
    [`scale_fill_economist()`](https://jrnold.github.io/ggthemes/reference/scale_economist.md))
  - Theme function (e.g.,
    [`theme_economist()`](https://jrnold.github.io/ggthemes/reference/theme_economist.md))
- `utils.R`: Shared utilities including `check_pal_n()`, `get_colors()`,
  and the `%||%` operator
- `geom-*.R`: Custom geoms like
  [`geom_rangeframe()`](https://jrnold.github.io/ggthemes/reference/geom_rangeframe.md)
  and
  [`geom_tufteboxplot()`](https://jrnold.github.io/ggthemes/reference/geom_tufteboxplot.md)
- `stat-*.R`: Custom stats like
  [`stat_fivenumber()`](https://jrnold.github.io/ggthemes/reference/stat_fivenumber.md)
- `base.R`: Contains
  [`theme_foundation()`](https://jrnold.github.io/ggthemes/reference/theme_foundation.md),
  the base theme that many other themes build upon

**data-raw/**: Data generation and theme definitions

- `build.R`: Master script that loads all theme data from YAML/XML files
  and builds the `ggthemes_data` object
- `theme-data/`: YAML and XML files defining colors, shapes, and
  palettes for each theme
- The build process converts these into tibbles stored in
  `ggthemes_data`

**ggthemes_data Structure**: A named list containing theme-specific data
(colors, palettes, shapes) accessed throughout the package. Each theme
has its own nested structure within this object.

### Theme Implementation Pattern

Most themes follow this structure:

1.  **Palette function** (`*_pal()`): Returns a function that generates
    n colors
    - Typically checks n against max_n using `check_pal_n()`
    - Returns colors from `ggthemes_data` based on the requested number
2.  **Scale functions**: Wrappers around ggplot2’s discrete_scale() or
    continuous_scale()
    - `scale_color_*()` and `scale_colour_*()` (both spellings
      supported)
    - `scale_fill_*()`
3.  **Theme function** (`theme_*()`): Defines complete plot appearance
    - Usually starts with
      [`theme_foundation()`](https://jrnold.github.io/ggthemes/reference/theme_foundation.md)
      or another base theme
    - Customizes elements using `theme()` with `element_*()` functions

### Data Loading System

The `data-raw/build.R` script:

1.  Creates a new environment `ggthemes_data`
2.  For each theme, defines a `load_*()` function that:
    - Reads YAML/XML from `data-raw/theme-data/`
    - Converts to tibbles using `map_dfr()` and `as_tibble()`
    - For shapes, converts UTF-8 characters to pch codes
3.  Saves the final list using
    `usethis::use_data(ggthemes_data, overwrite = TRUE)`

### Testing Strategy

Test files are organized **per theme**, not strictly per `R/` source
file, so a single `test-tableau.R` covers the palettes, scales, and
theme together.

Three complementary layers:

- **Structural assertions** — the bulk of the suite. Checks against the
  theme object itself (`expect_s3_class(theme_economist(), "theme")`,
  `expect_equal(thm$text$family, "mono")`) and against palette functions
  (length, `max_n`, hex validity, error and warning behaviour). These
  catch what someone thought to assert on, and nothing else.
- **Visual regression (vdiffr)** — every exported theme has an
  `expect_doppelganger()` baseline built from the shared
  `theme_test_plot()` figure in `helper-plots.R`, plus swatch-grid
  baselines for the Tableau ordered and regular palette families and for
  the package’s discrete palettes. Baselines live in
  `tests/testthat/_snaps/`.
- **Palette property assertions** — `test-palettes.R` asserts invariants
  over whole palette families rather than one palette at a time: valid
  hex, no duplicate colours, stable lengths (snapshotted), monotone
  lightness for sequential ramps, no out-of-family colour, and
  per-channel monotonicity for grey ramps. These are device-independent
  and name the offending palette and index, so they diagnose better than
  an SVG diff. Palette-specific regressions stay in `test-tableau.R`.

#### vdiffr and when it runs

`vdiffr` is in `Suggests`, so `helper-vdiffr.R` follows ggplot2’s
convention: it aliases
[`vdiffr::expect_doppelganger()`](https://vdiffr.r-lib.org/reference/expect_doppelganger.html)
when vdiffr is installed, and otherwise skips — unless
`VDIFFR_RUN_TESTS="true"`, in which case a missing vdiffr is an error
rather than a silent loss of coverage. The R-CMD-check workflow sets
that variable on the `release` R version only.

Visual tests **do** run on GitHub Actions, because
`r-lib/actions/setup-r` exports `NOT_CRAN=true`. They **do not** run on
CRAN, because vdiffr delegates to
`testthat::expect_snapshot_file(cran = FALSE)`. Both behaviours are
intended; neither requires configuration in this repository.

**Never accept a changed baseline without looking at it.** Because this
package’s entire output is images, a baseline regenerated from buggy
output locks the bug in and turns the suite green. Review before
accepting.

### Code Style

Enforced by [air](https://tidyverse.org/blog/2025/02/air/) and
[lintr](https://lintr.r-lib.org/); generally [tidyverse
style](https://style.tidyverse.org/).

- Line length of 120 (wider than the tidyverse default)
- `air` configuration: `air.toml`
- `lintr` configuration: `.lintr`

#### Code review checklist (not lintable)

`air` and `lintr` catch whitespace, line length, `<-`, naming case, and
similar. A reviewer should check what they cannot, drawn from the
[tidyverse style guide](https://style.tidyverse.org/) and the [tidy
design principles](https://design.tidyverse.org/). The 120-column limit
above overrides the style guide’s 80; treat a function that is hard to
fit in 80 as a design smell, not a violation.

**Names and structure**

- Functions are verbs, variables are nouns. Names are concise but
  meaningful; nothing shadows a base or ggplot2 function.
- No dots in new function or class names outside S3 methods.
- Don’t encode data in names (`model_2018`, `model_2019`); use a list or
  data frame.
- No assignment inside calls except to capture a side effect.
- [`return()`](https://rdrr.io/r/base/function.html) only for early
  exits. Control-flow modifiers
  ([`return()`](https://rdrr.io/r/base/function.html),
  [`stop()`](https://rdrr.io/r/base/stop.html),
  [`next`](https://rdrr.io/r/base/Control.html)) get their own braced
  line, and `if` conditions use `&&`/`||`, not `&`/`|`.
- Prefer early returns or a helper over deep nesting.

**Comments**

- Comments explain why (a decision, a surprising finding, a source), not
  what the code does. If a comment restates the code, delete it or
  rename something.

**Pipes**

- Pipe a sequence of steps on one primary object. Don’t pipe across
  several objects, and break the chain into a named intermediate when
  the name aids the reader.
- Do data filtering and reshaping before `ggplot()`, not inside its
  `data` argument.

**Function design**

- The primary input (the thing being transformed) comes first; required
  arguments have no default and optional ones do; `...` goes after
  required arguments, before optional ones.
- Defaults are short and not magical: the function must behave the same
  whether a default is passed explicitly or omitted (use `NULL` and
  resolve inside; avoid
  [`missing()`](https://rdrr.io/r/base/missing.html)).
- Prefer an enum
  ([`match.arg()`](https://rdrr.io/r/base/match.arg.html)/`arg_match()`)
  over a boolean when the argument selects a strategy, even with two
  choices.
- Return type depends on input types, never on input values (type
  stability).
- Side-effect functions (printing, saving) return their first argument
  invisibly. Keep computation and side effects in separate functions,
  and restore any changed global state with
  [`on.exit()`](https://rdrr.io/r/base/on.exit.html)/`withr`.
- Don’t introduce a new argument whose meaning depends on another
  argument’s value.

**Error messages** (use `cli`; see the `cli` skill)

- Lead with a short sentence-case problem statement ending in a period.
  Use “must” when you know what was expected
  (`` `n` must be a number, not a string. ``); use “Can’t” when you
  can’t say.
- Put detail in bullets (`x` for problems, `i` for context), singular,
  with argument names in backticks. Give a hint last, and only when the
  fix is clear and common.
- Don’t blame an argument, or guess at a cause, you haven’t verified.

**Docs and NEWS** (also see the `roxygen-style` skill)

- Titles are sentence case with no final period. `@param` and `@returns`
  start with a capital and end in a period. Use `@inheritParams` and
  `@family` rather than copy text.
- Link a function on first mention; backtick `TRUE`, `NULL`, and
  argument names.
- NEWS bullets address users, not developers: function name near the
  front, present tense, say what now happens, end with a period, one
  line while in development.

**Tests**

- The test file mirrors the `R/` file where the project allows it; here
  it is per theme (see Testing Strategy). Test names say the behaviour
  being checked.

### Spelling

Check spelling using the [spelling](https://docs.ropensci.org/spelling/)
package.

``` bash
# Run spell check
Rscript tests/spelling.R

# Update wordlist interactively (adds new words found in documentation)
Rscript -e 'spelling::update_wordlist()'
```

The custom wordlist is stored in `inst/WORDLIST` and contains
project-specific terms like:

- Package names (ggplot, vdiffr, pkgdown)
- Theme names (fivethirtyeight, solarized, stata)
- Author names and proper nouns
- Technical terms specific to this project

When spell check finds new valid words, add them to `inst/WORDLIST`
using
[`spelling::update_wordlist()`](https://docs.ropensci.org/spelling/reference/wordlist.html).

[`spelling::update_wordlist()`](https://docs.ropensci.org/spelling/reference/wordlist.html)
rewrites `inst/WORDLIST` in R’s locale order; the file is C-locale
sorted, so re-sort with `sort(method = "radix")` to keep the diff
minimal.

## Key Concepts

**theme_foundation()**: Located in `base.R`, this is the minimal base
theme that other themes extend. It sets basic defaults for all ggplot2
elements.

**Color Extraction**: The `get_colors()` utility in `utils.R` filters
`ggthemes_data` by color names and extracts hex values.

**Shape Encoding**: Shapes use negative integers as pch codes, converted
from UTF-8 using `utf_8_to_pch()` in `data-raw/build.R`.
