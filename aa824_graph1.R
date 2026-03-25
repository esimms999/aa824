library(sf)
library(ggplot2)
library(ggspatial)

points_sf <- st_as_sf(aa824_data, coords = c("Longitude", "Latitude"), crs = 4326)

ggplot() +
  annotation_map_tile(type = "osm", zoomin = -1) +   # -1 = slightly lower zoom
  geom_path(data = aa824_data, aes(x = Longitude, y = Latitude),
            color = "black", linewidth = 1) +
  geom_sf(data = points_sf, aes(color = MPH), size = 3) +
  scale_color_viridis_c(option = "plasma") +
  theme_minimal()

ggplot() +
  annotation_map_tile(type = "osm", zoomin = -1) +   # -1 = slightly lower zoom
  geom_path(data = aa824_data, aes(x = Longitude, y = Latitude),
            color = "black", linewidth = 1) +
  geom_sf(data = points_sf, aes(color = Feet), size = 3) +
  scale_color_viridis_c(option = "plasma") +
  theme_minimal()
