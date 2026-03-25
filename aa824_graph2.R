library(sf)
library(ggplot2)
library(ggspatial)
library(viridis)      # for better color scales

# Prepare data
points_sf <- st_as_sf(aa824_data,
                      coords = c("Longitude", "Latitude"),
                      crs = 4326)

# Plot with better aesthetics
ggplot() +
  # High-quality basemap
  annotation_map_tile(type = "osm", zoomin = -1, alpha = 0.9) +

  # Flight path (thicker, smoother line with subtle glow)
  geom_path(data = aa824_data,
            aes(x = Longitude, y = Latitude),
            color = "white",
            linewidth = 1.8,
            alpha = 0.9) +
  geom_path(data = aa824_data,
            aes(x = Longitude, y = Latitude),
            color = "#1f78b4",
            linewidth = 1.1,
            alpha = 0.85) +

  # Points colored by altitude
  geom_sf(data = points_sf,
          aes(color = Feet),
          size = 3.2,
          alpha = 0.95,
          shape = 16) +

  # Better color scale
  scale_color_viridis_c(option = "plasma",
                        name = "Altitude (feet)",
                        breaks = scales::pretty_breaks(n = 7)) +

  # Labels and theme
  labs(title = "Flight Track",
       subtitle = "Colored by Altitude • Data: aa824",
       caption = "Basemap: OpenStreetMap") +

  theme_minimal(base_size = 14) +
  theme(
    plot.title = element_text(face = "bold", size = 16),
    plot.subtitle = element_text(size = 12, color = "gray30"),
    legend.position = "right",
    legend.title = element_text(face = "bold"),
    panel.grid = element_blank(),
    axis.title = element_blank()
  ) +
  # Optional: Add a subtle north arrow and scale bar
  annotation_north_arrow(location = "tl",
                         which_north = "true",
                         pad_x = unit(0.1, "in"),
                         pad_y = unit(0.1, "in"),
                         style = north_arrow_fancy_orienteering) +
  annotation_scale(location = "br", width_hint = 0.3)
