# economist_2017_map_colour rejects unknown names and groups

    Code
      economist_2017_map_colour(c("sea", "ocean"))
    Condition
      Error in `economist_2017_map_colour()`:
      ! Unknown map colour "ocean".
      i See `economist_2017_map_colour()` for the names.

---

    Code
      economist_2017_map_colour(group = "pink")
    Condition
      Error in `economist_2017_map_colour()`:
      ! `group` must be one of "standard", "focus_green", "focus_orange", "focus_red", "highlight", "data_map", "white_map", "grey", "black", "street", "locator", or "line", not "pink".
      i Did you mean "line"?

---

    Code
      economist_2017_map_colour(1)
    Condition
      Error in `economist_2017_map_colour()`:
      ! `name` must be a character vector or `NULL`.

# economist_2017_map_steps_pal reverses with direction

    Code
      economist_2017_map_steps_pal("purple", direction = 2)
    Condition
      Error in `economist_2017_map_steps_pal()`:
      ! `direction` must be 1 or -1, not 2.

---

    Code
      economist_2017_map_steps_pal("pink")
    Condition
      Error in `economist_2017_map_steps_pal()`:
      ! `hue` must be one of "red", "blue", "purple", "yellow", "green", "stone", "yellow_blue", "green_purple", "stone_green", or "blue_red", not "pink".

# economist_2017_map_line scales with base_size

    Code
      economist_2017_map_line("pink")
    Condition
      Error in `economist_2017_map_line()`:
      ! `type` must be one of "national_border", "regional_border", "area_border", "disputed_border", "river", "lake", "road", "coastline", "naval_boundary", "scale", "key_box", "label", "arrow", "street_border", "locator_box", or "locator_focus_box", not "pink".

---

    Code
      economist_2017_map_line("river", base_size = -1)
    Condition
      Error in `economist_2017_map_line()`:
      ! `base_size` must be a single positive number.

# economist_2017_map_icon scales with base_size

    Code
      economist_2017_map_icon("town")
    Condition
      Error in `economist_2017_map_icon()`:
      ! `type` must be one of "city" or "capital", not "town".

# economist_2017_map_text scales with base_size

    Code
      economist_2017_map_text("town")
    Condition
      Error in `economist_2017_map_text()`:
      ! `type` must be one of "city", "capital", "nation", "nation_focus", "area", "area_focus", "area_2", "area_focus_2", "province", "province_focus", "province_2", "province_focus_2", "river", "sea", "ocean", "road", "scale", "source", "key_title", "key_subtitle", or "highlight_box", not "town".

# economist_2017_map_label sets capitals and tracking

    Code
      economist_2017_map_label("x", "town")
    Condition
      Error in `economist_2017_map_label()`:
      ! `type` must be one of "city", "capital", "nation", "nation_focus", "area", "area_focus", "area_2", "area_focus_2", "province", "province_focus", "province_2", "province_focus_2", "river", "sea", "ocean", "road", "scale", "source", "key_title", "key_subtitle", or "highlight_box", not "town".

# economist_2017_map_crs gives a PROJ string for every region

    Code
      economist_2017_map_crs("mars")
    Condition
      Error in `economist_2017_map_crs()`:
      ! `region` must be one of "world", "north_america", "united_states", "canada", "south_america", "britain", "europe", "russia", "china", or "australia", not "mars".

# a highlight block of more than three lines warns

    Code
      economist_2017_map_block(4)
    Condition
      Warning:
      A highlight block holds at most 3 lines; the guide puts longer labels in a key.
    Output
      $height
      [1] 45
      
      $padding
      [1] 8
      

# geom_label_economist_2017_map checks its arguments

    Code
      geom_label_economist_2017_map(stem = -1)
    Condition
      Error in `geom_label_economist_2017_map()`:
      ! `stem` must be a single non-negative number of points.

---

    Code
      geom_label_economist_2017_map(dot = "a")
    Condition
      Error in `geom_label_economist_2017_map()`:
      ! `dot` must be a single non-negative number of points.

---

    Code
      geom_label_economist_2017_map(side = "middle")
    Condition
      Error in `geom_label_economist_2017_map()`:
      ! `side` must be one of "top", "bottom", "left", or "right", not "middle".

# economist_2017_map_locator checks its data

    Code
      economist_2017_map_locator(data.frame(x = 1))
    Condition
      Error in `economist_2017_map_locator()`:
      ! `land` must be an sf object, or a data frame with columns long, lat and group.

---

    Code
      economist_2017_map_locator(locator_land(), focus = 1)
    Condition
      Error in `economist_2017_map_locator()`:
      ! `focus` must be an sf object, or a data frame with columns long, lat and group.

---

    Code
      economist_2017_map_locator(locator_land(), box = 1:3)
    Condition
      Error in `economist_2017_map_locator()`:
      ! `box` must be `c(xmin, xmax, ymin, ymax)` or `NULL`.

# annotation_economist_2017_map_locator places a locator in a corner

    Code
      annotation_economist_2017_map_locator(land, margin = -1)
    Condition
      Error in `annotation_economist_2017_map_locator()`:
      ! `margin` must be a single non-negative number of points.

