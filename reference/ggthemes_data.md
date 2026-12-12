# Palette and theme data

`ggthemes_data` is a list of the colors, shapes, and other values used
in the themes and palettes of this package. Its structure is internal
and subject to change.

## Usage

``` r
ggthemes_data
```

## Format

A `list` object.

## Details

`ggthemes_data$stata$colors$names` spans both generations of Stata's
named colors: the classic set plus the `gs0`–`gs16` gray scale, and the
`stc1`–`stc15` colors added in Stata 18. See
[`stata_pal()`](https://jrnold.github.io/ggthemes/reference/stata_pal.md).

Colors, shapes and linetypes are stored with the theme they belong to.
The [Package data](https://jrnold.github.io/ggthemes/articles/data.html)
article on the package website draws every one of them. `ggthemes_data`
contains no fonts: themes set their typefaces in code.

`ggthemes_data$economist` contains the classic (pre-2017) colors used by
[`theme_economist()`](https://jrnold.github.io/ggthemes/reference/theme_economist.md)
and
[`economist_pal()`](https://jrnold.github.io/ggthemes/reference/economist_pal.md):
`bg` (grounds, panels and the red) and `fg` (series colors).
`ggthemes_data$economist$palette` gives the classic palette as print
specs: the CMYK of each color, inferred from the web images of the print
charts since no primary source has been found; `hex`, that CMYK rendered
through US Web Coated SWOP, the profile the web images of print charts
were exported with for most of 2010 to 2018, which is the value `bg` and
`fg` use (Economist Red is the brand guide's screen value); and a
`confidence` in the inference ("known", "high", "medium" or "low").

`ggthemes_data$economist_2017` contains the colors of *The Economist
visual styleguide* (v1.2, 4 May 2017), one complete set per medium
(`print` and `web`): the ground, gridline, text, baseline, source and
accent colors used by
[`theme_economist_2017()`](https://jrnold.github.io/ggthemes/reference/theme_economist_2017.md),
the categorical palettes used by
[`economist_2017_pal()`](https://jrnold.github.io/ggthemes/reference/economist_2017_pal.md),
and the equal-lightness ramps used by
[`economist_2017_gradient_pal()`](https://jrnold.github.io/ggthemes/reference/economist_2017_gradient_pal.md).
The palettes and ramps are the same for both media.
`ggthemes_data$economist_2017$print$swatches` lists every swatch of the
guide's print chart palette: its name and group as the guide gives them,
the CMYK it specifies (`c`, `m`, `y`, `k`, in percent), and that CMYK
converted to sRGB through ISO Coated v2 (FOGRA39), relative colorimetric
with black-point compensation. The print colors are drawn from these
swatches, except the black text and source text, which convert their K
percentage directly. `ggthemes_data$economist_2017$web$swatches` lists
the hex swatches of the guide's web palette page, for reference.

`ggthemes_data$economist_design_system` contains the complete color
tokens extracted from the current Economist Design System and Marber
documentation. Numeric HSL is the canonical representation; the
published HEX, RGB, HSL, and (where available) CMYK values are retained
as documented source fields. The object also includes derived five-point
HSL ramps for the main color families. These product tokens are kept
separate from the observed chart palettes in
`ggthemes_data$economist_2024`.

`ggthemes_data$economist_2024$print$palette` gives the 2024 print colors
as print specs: the CMYK build of each, inferred as the simplest one
whose rendering through U.S. Web Coated (SWOP) v2 comes closest to the
color in published charts, with that rendering (`hex`), the observed
color (`observed`), the CIEDE2000 difference between them (`delta_e`)
and a confidence. The print colors are close to renderings of their own
CMYK builds, not ICC conversions of the web colors. Only the red and
dark gray builds match their observed colors exactly; the others are off
by a `delta_e` of up to 0.6 and the text color by 1.8, so the palettes
and scales use the observed colors
(`ggthemes_data$economist_2024$print$qualitative`), not `hex`.

## Examples

``` r
library(scales)

## One element per theme
names(ggthemes_data)
#>  [1] "solarized"               "ptol"                   
#>  [3] "economist_2017"          "calc"                   
#>  [5] "numbers"                 "tableau"                
#>  [7] "few"                     "manyeyes"               
#>  [9] "gdocs"                   "excel"                  
#> [11] "economist_design_system" "economist_2024"         
#> [13] "selenized"               "wsj"                    
#> [15] "colorblind"              "shapes"                 
#> [17] "stata"                   "hc"                     
#> [19] "fivethirtyeight"         "economist"              

## Colors are stored as tables of names and hex values ...
ggthemes_data$fivethirtyeight
#> # A tibble: 6 × 2
#>   name        value  
#>   <chr>       <chr>  
#> 1 Dark Gray   #3C3C3C
#> 2 Medium Gray #D2D2D2
#> 3 Light Gray  #F0F0F0
#> 4 Red         #FF2700
#> 5 Blue        #008FD5
#> 6 Green       #77AB43
show_col(ggthemes_data$fivethirtyeight$value)


## ... as plain hex vectors ...
show_col(ggthemes_data$manyeyes)


## ... or once per number of colors
show_col(ggthemes_data$solarized$palettes$blue[[4]])


## Shapes give a base R symbol (pch), where there is one, and the Unicode
## character they were transcribed from
stata_shapes <- ggthemes_data$stata$shapes
stata_shapes[c("symbolstyle", "character", "pch")]
#> # A tibble: 22 × 3
#>    symbolstyle character   pch
#>    <chr>       <chr>     <int>
#>  1 circle      ●            16
#>  2 diamond     ⬥            18
#>  3 triangle    ▲            17
#>  4 square      ■            15
#>  5 plus        ➕            3
#>  6 X           ✖             4
#>  7 smcircle    •            16
#>  8 smdiamond   ⬩            18
#>  9 smsquare    ▪            15
#> 10 smtriangle  ▴            17
#> # ℹ 12 more rows
show_shapes(stata_shapes$pch)


## Linetypes are dash patterns
show_linetypes(ggthemes_data$stata$linetypes[1:10])
```
