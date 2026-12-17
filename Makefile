RSCRIPT = Rscript

all: build

.PHONY: build
build: docs site data

.PHONY: test
test:
	$(RSCRIPT) -e 'devtools::check()'

# Before a CRAN submission: adds the PDF manual (needs LaTeX) and CRAN's
# incoming checks, which `make test` skips, and fails on any NOTE. It checks a
# clean export of HEAD: R CMD build copies the whole directory before applying
# .Rbuildignore, so a revdep run writing to revdep/ makes an in-place build fail.
.PHONY: release-check
release-check:
	tmp=$$(mktemp -d) && git archive HEAD | tar -x -C "$$tmp" && cd "$$tmp" && \
	$(RSCRIPT) -e 'devtools::check(remote = TRUE, manual = TRUE, error_on = "note")'

# Reverse-dependency check on GitHub Actions (r-devel/recheck), for the current
# branch as pushed: the run checks out GitHub's copy, not the working tree.
# WHICH=strong skips dependents that only suggest ggthemes.
REF ?= $(shell git branch --show-current)
WHICH ?= most

# REF and WHICH reach the shell only as quoted environment variables, and are
# checked first: git allows `;`, `$(` and backticks in branch names.
.PHONY: recheck
recheck: export REF := $(REF)
recheck: export WHICH := $(WHICH)
recheck:
	@case "$$WHICH" in most|strong) ;; *) echo "WHICH must be most or strong."; exit 1;; esac
	@if ! printf '%s' "$$REF" | grep -Eq '^[A-Za-z0-9._/-]+$$' || \
	  ! git check-ref-format --branch "$$REF" >/dev/null 2>&1; then \
	  echo "Not a usable branch name: $$REF"; exit 1; fi
	@if [ "$$(git rev-parse HEAD)" != "$$(git rev-parse "$$REF@{upstream}" 2>/dev/null)" ]; then \
	  echo "$$REF doesn't match its pushed copy; push it first."; exit 1; fi
	gh workflow run recheck.yaml --ref "$$REF" -f which="$$WHICH"
	@sleep 5; gh run list --workflow recheck.yaml --branch "$$REF" --limit 1
	@echo "Follow it with: gh run watch <run-id>; logs: gh run download <run-id>"

.PHONY: docs
docs:
	$(RSCRIPT) -e 'devtools::document()'

.PHONY: site
site:
	$(RSCRIPT) -e 'pkgdown::build_site()'

.PHONY: data
data:
	$(RSCRIPT) data-raw/build.R

# Lint baseline: the hooks in .pre-commit-config.yaml are the single source of truth;
# these targets just run them.

# Install the git hooks (pre-commit and pre-push)
.PHONY: setup
setup:
	prek install

# Every check, including the slow pre-push ones
.PHONY: lint
lint:
	prek run --all-files
	prek run --all-files --hook-stage pre-push

# Apply fixes: formatters, then typos' safe fixes
.PHONY: fix
fix:
	-prek run --all-files
	-typos --write-changes

# Run one hook on every file, e.g. `make hook HOOK=lintr`
.PHONY: hook
hook:
	prek run $(HOOK) --all-files

.PHONY: style
style:
	./scripts/format

README.md: README.Rmd
	$(RSCRIPT) -e 'knitr::knit("$<", output = "$@", quiet = TRUE)'
