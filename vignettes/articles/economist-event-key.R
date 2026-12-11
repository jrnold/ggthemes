# The key listed below a numbered timeline (the guide's mobile version): one row per numbered event, its badge on the
# left. Plain HTML, so the articles need no table package.
event_key <- function(key, event, badge, fill = NA, note = NULL) {
  font <- "'Fira Sans Condensed','Roboto Condensed','Arial Narrow',sans-serif"
  row_fill <- if (is.na(fill)) "" else sprintf("background:%s;", fill)
  rows <- sprintf(
    paste0(
      '<div style="display:flex;gap:4pt;padding:1.5pt 2pt;margin-bottom:2pt;%s">',
      '<span style="flex:0 0 12pt">%s</span><span>%s</span></div>'
    ),
    row_fill,
    badge(key),
    htmltools::htmlEscape(event)
  )
  note <- if (is.null(note)) {
    ""
  } else {
    sprintf('<div style="margin-top:3pt;font-size:6.5pt;line-height:8pt">%s</div>', note)
  }
  knitr::asis_output(paste0(
    '<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Fira+Sans+Condensed:wght@300;400;500;700',
    '&amp;display=swap">',
    sprintf('<div style="width:160pt;font-family:%s;font-size:7pt;line-height:9pt;margin-bottom:1em">', font),
    paste(rows, collapse = ""),
    note,
    "</div>"
  ))
}

# The source line with any footnotes ranged right, as under a chart. Both are HTML.
event_key_source <- function(source, footnote = "") {
  sprintf(
    paste0(
      '<div style="display:flex;justify-content:space-between;align-items:flex-end;gap:6pt">',
      '<span>%s</span><span style="text-align:right">%s</span></div>'
    ),
    source,
    footnote
  )
}
