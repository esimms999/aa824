library(sf)
library(ggplot2)
library(ggspatial)

# Prepare your data
points_sf <- st_as_sf(aa824_data,
                      coords = c("Longitude", "Latitude"),
                      crs = 4326)

# Major cities with positioning
major_cities <- data.frame(
  city = c("Chicago", "Philadelphia", "Los Angeles",
           "Dallas", "St. Louis", "Seattle",
           "Helena", "Cheyenne"),
  lon = c(-87.6298, -75.1652, -118.2437,
          -96.7969, -90.1994, -122.3321,
          -112.0360, -104.8214),
  lat = c(41.8781, 39.9526, 34.0522,
          32.7767, 38.6270, 47.6062,
          46.5884, 41.1400),
  hjust = c(-0.15, 0.8, 0.25, -0.15, -0.15, -0.15, -0.15, 1.1),
  vjust = c(0, -1.2, -1.1, 0, -0.8, 0, 0, -0.5)
)

ggplot() +
  # White background
  theme_minimal() +
  theme(
    panel.background = element_rect(fill = "white"),
    plot.background = element_rect(fill = "white"),
    panel.grid.major = element_blank(),
    panel.grid.minor = element_blank(),
    axis.title = element_blank(),
    axis.text.x = element_blank(),
    axis.ticks.x = element_blank()
  ) +

  # Pale green USA land - same thickness as state borders
  borders("usa",
          fill = "#d4e6c9",
          colour = "black",
          linewidth = 0.35) +     # ← Same thickness as states

  # State borders
  borders("state",
          colour = "gray40",
          linewidth = 0.35) +

  # Flight path colored by altitude
  geom_path(data = aa824_data,
            aes(x = Longitude, y = Latitude, color = Feet),
            linewidth = 1.5,
            alpha = 0.92) +

  # City points
  geom_point(data = major_cities,
             aes(x = lon, y = lat),
             color = "black",
             size = 2.8) +

  # City labels
  geom_text(data = major_cities,
            aes(x = lon, y = lat, label = city, hjust = hjust, vjust = vjust),
            color = "black",
            size = 3.6,
            fontface = "bold") +

  scale_color_viridis_c(option = "plasma", name = "Altitude (ft)") +

  labs(title = "AA824: PHL to LAX",
       subtitle = "Colored by Altitude",
       caption = "March 19, 2026") +

  theme(
    plot.title = element_text(face = "bold", size = 16),
    legend.position = "right"
  ) +
  coord_sf(xlim = c(-125, -66),
           ylim = c(24, 50),
           expand = FALSE)
