# Choose a font for the Economist 2017 theme

The guide sets charts in Econ Sans Condensed, which is not publicly
available. `economist_2017_font()` returns the first of `families` that
is installed, and `fallback` if none is. The defaults are the closest
openly licensed substitutes: Fira Sans Condensed, a humanist sans of the
same width class, then Roboto Condensed.

## Usage

``` r
economist_2017_font(
  families = c("Fira Sans Condensed", "Roboto Condensed"),
  fallback = "sans"
)
```

## Arguments

- families:

  Font families to try, in order of preference.

- fallback:

  The family to use if none of `families` is installed.

## Value

A single font family name, for `base_family` of
[`theme_economist_2017()`](https://jrnold.github.io/ggthemes/reference/theme_economist_2017.md)
or the `family` of a text geom.

## Details

A font counts as installed if 'systemfonts', which the 'ragg' and
'svglite' devices use to find fonts, lists it among the system fonts or
the fonts registered with
[`systemfonts::register_font()`](https://systemfonts.r-lib.org/reference/register_font.html).
Without 'systemfonts', the result is always `fallback`. So is it when
the open graphics device is base R's
[`grDevices::pdf()`](https://rdrr.io/r/grDevices/pdf.html) or
[`grDevices::postscript()`](https://rdrr.io/r/grDevices/postscript.html),
which know only their own font database and fail on any other family.

## See also

Other economist 2017:
[`economist_2017_chart()`](https://jrnold.github.io/ggthemes/reference/economist_2017_chart.md),
[`economist_2017_footnote()`](https://jrnold.github.io/ggthemes/reference/economist_2017_footnote.md),
[`economist_2017_gradient_pal()`](https://jrnold.github.io/ggthemes/reference/economist_2017_gradient_pal.md),
[`economist_2017_pal()`](https://jrnold.github.io/ggthemes/reference/economist_2017_pal.md),
[`economist_2017_size()`](https://jrnold.github.io/ggthemes/reference/economist_2017_size.md),
[`economist_2017_year()`](https://jrnold.github.io/ggthemes/reference/economist_2017_year.md),
[`geom_label_economist_2017()`](https://jrnold.github.io/ggthemes/reference/geom_label_economist_2017.md),
[`geom_scale_break_economist_2017()`](https://jrnold.github.io/ggthemes/reference/geom_scale_break_economist_2017.md),
[`geom_timeline_economist_2017`](https://jrnold.github.io/ggthemes/reference/geom_timeline_economist_2017.md),
[`guide_axis_economist_2017()`](https://jrnold.github.io/ggthemes/reference/guide_axis_economist_2017.md),
[`scale_colour_economist_2017()`](https://jrnold.github.io/ggthemes/reference/scale_economist_2017.md),
[`theme_economist_2017()`](https://jrnold.github.io/ggthemes/reference/theme_economist_2017.md)

## Examples

``` r
economist_2017_font()
#> [1] "Fira Sans Condensed"
# Prefer another font, falling back to the defaults
economist_2017_font(c("Source Sans 3", "Fira Sans Condensed", "Roboto Condensed"))
#> [1] "Fira Sans Condensed"
```
