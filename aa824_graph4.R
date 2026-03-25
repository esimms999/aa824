library(sf)
library(ggplot2)
library(ggspatial)
library(dplyr)
library(patchwork)

# Prepare data
points_sf <- st_as_sf(aa824_data,
                      coords = c("Longitude", "Latitude"),
                      crs = 4326)

# Major cities
major_cities <- data.frame(
  city = c("Chicago", "Philadelphia", "Los Angeles",
           "Dallas", "Seattle", "Helena", "Cheyenne"),
  lon = c(-87.6298, -75.1652, -118.2437,
          -96.7969, -122.3321, -112.0360, -104.8214),
  lat = c(41.8781, 39.9526, 34.0522,
          32.7767, 47.6062, 46.5884, 41.1400),
  hjust = c(-0.15, 0.8, 0.25, -0.15, -0.15, -0.15, 1.1),
  vjust = c(0, -1.2, -1.1, 0, 0, 0, -0.5)
)

# Common theme
base_theme <- theme_minimal() +
  theme(
    panel.background = element_rect(fill = "white"),
    plot.background = element_rect(fill = "white"),
    panel.grid.major = element_blank(),
    panel.grid.minor = element_blank(),
    axis.title = element_blank(),
    axis.text.x = element_blank(),
    axis.ticks.x = element_blank(),
    axis.text.y = element_blank(),
    axis.ticks.y = element_blank(),
    plot.title = element_text(face = "bold", size = 16),
    legend.position = "right"
  )

# Plot 1: Altitude
p1 <- ggplot() +
  base_theme +
  borders("usa", fill = "#d4e6c9", colour = "black", linewidth = 0.35) +
  borders("state", colour = "gray40", linewidth = 0.35) +
  geom_path(data = aa824_data, aes(x = Longitude, y = Latitude),
            color = "black", linewidth = 1.6, alpha = 0.9) +
  geom_sf(data = points_sf, aes(color = Feet), size = 3.2, alpha = 0.9) +
  geom_point(data = major_cities, aes(x = lon, y = lat), color = "black", size = 2.8) +
  geom_text(data = major_cities,
            aes(x = lon, y = lat, label = city, hjust = hjust, vjust = vjust),
            color = "black",
            size = 3.5) +                    # ← Not bold
  scale_color_viridis_c(option = "plasma", name = "Altitude (ft)") +
  labs(title = NULL)   # No subtitle

# Plot 2: Speed
p2 <- ggplot() +
  base_theme +
  borders("usa", fill = "#d4e6c9", colour = "black", linewidth = 0.35) +
  borders("state", colour = "gray40", linewidth = 0.35) +
  geom_path(data = aa824_data, aes(x = Longitude, y = Latitude),
            color = "black", linewidth = 1.6, alpha = 0.9) +
  geom_sf(data = points_sf, aes(color = MPH), size = 3.2, alpha = 0.9) +
  geom_point(data = major_cities, aes(x = lon, y = lat), color = "black", size = 2.8) +
  geom_text(data = major_cities,
            aes(x = lon, y = lat, label = city, hjust = hjust, vjust = vjust),
            color = "black",
            size = 3.5) +                    # ← Not bold
  scale_color_viridis_c(option = "magma", name = "Speed (MPH)") +
  labs(title = NULL)   # No subtitle

# Combine with main title at the top
(p1 / p2) +
  plot_annotation(
    title = "AA824: PHL to LAX on March 19, 2026",
    theme = theme(
      plot.title = element_text(face = "bold", size = 18, hjust = 0.5)
    )
  ) +
  plot_layout(heights = c(1, 1))
