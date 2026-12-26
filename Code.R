# ==============================================================================
# ERGANI-CERMIK FOLD BELT (SOUTHEASTERN TURKIYE)
# COMPLETE 13-STAGE REPRODUCIBLE GEOMORPHOMETRIC WORKFLOW (SINGLE-BLOCK R)
# Author: Ahmet Solmaz
# Outputs: Publication-grade English Maps (North Arrow, Scale, Borders),
#          Statistical Figures (300 DPI PNG & TIFF), and Excel (.xlsx) Workbook
# ==============================================================================

options(scipen = 999, warn = -1)

# 1. PACKAGE INSTALLATION & LOADING (STAGE 1)
req_pkgs <- c(
  "terra", "sf", "elevatr", "whitebox", "geodata",
  "ggplot2", "ggspatial", "dplyr", "tidyr", "purrr",
  "exactextractr", "openxlsx", "circular", "corrplot",
  "factoextra", "viridis"
)

missing_pkgs <- req_pkgs[!req_pkgs %in% rownames(installed.packages())]
if (length(missing_pkgs) > 0) {
  install.packages(missing_pkgs, dependencies = TRUE)
}
invisible(lapply(req_pkgs, library, character.only = TRUE))

# Create a fresh timestamped output directory
run_stamp <- format(Sys.time(), "%Y%m%d_%H%M%S")
out_root  <- file.path(getwd(), paste0("Ergani_Cermik_Geomorphometry_Outputs_", run_stamp))
dir_raw   <- file.path(out_root, "01_Raw_Data")
dir_ras   <- file.path(out_root, "02_Rasters")
dir_vec   <- file.path(out_root, "03_Vectors")
dir_png   <- file.path(out_root, "04_Figures_PNG_300dpi")
dir_tiff  <- file.path(out_root, "05_Figures_TIFF_300dpi")
dir_tbl   <- file.path(out_root, "06_Excel_Results")

invisible(lapply(c(dir_raw, dir_ras, dir_vec, dir_png, dir_tiff, dir_tbl),
                 dir.create, recursive = TRUE, showWarnings = FALSE))

cat(">>> Output folder created:", out_root, "\n")
cat(">>> R version:", R.version.string, "| CPU cores:", parallel::detectCores(), "\n")

# Initialize WhiteboxTools engine
wbt_ok <- tryCatch({
  whitebox::wbt_init(check_version = FALSE)
  TRUE
}, error = function(e) FALSE)

if (!wbt_ok) {
  whitebox::install_whitebox()
  whitebox::wbt_init()
}

# Helper function to save both PNG and TIFF (300 DPI)
save_pub_fig <- function(plot_obj, filename_base, w = 8.5, h = 6.5) {
  ggsave(file.path(dir_png,  paste0(filename_base, ".png")),  plot_obj,
         width = w, height = h, dpi = 300, bg = "white")
  ggsave(file.path(dir_tiff, paste0(filename_base, ".tiff")), plot_obj,
         width = w, height = h, dpi = 300, compression = "lzw", bg = "white")
}

# Helper for academic map theme with Borders, North Arrow & Scale Bar
map_theme_base <- function(title_txt, subtitle_txt = "") {
  list(
    ggspatial::annotation_scale(location = "bl", width_hint = 0.25, style = "bar", text_cex = 0.8),
    ggspatial::annotation_north_arrow(
      location = "tr", which_north = "true",
      style = ggspatial::north_arrow_fancy_orienteering(text_size = 8),
      height = grid::unit(1.1, "cm"), width = grid::unit(1.1, "cm")
    ),
    labs(title = title_txt, subtitle = subtitle_txt, x = "Easting (m)", y = "Northing (m)"),
    theme_minimal(base_size = 11),
    theme(
      plot.title = element_text(face = "bold", size = 12.5),
      plot.subtitle = element_text(size = 9.5, color = "grey30"),
      panel.border = element_rect(color = "grey30", fill = NA, linewidth = 0.6),
      legend.position = "right",
      legend.title = element_text(face = "bold", size = 9)
    )
  )
}

crs_utm <- "EPSG:32637" # WGS 84 / UTM Zone 37N

# ==============================================================================
# 2. STUDY AREA DEFINITION (STAGE 2)
# ==============================================================================
cat(">>> Stage 2: Downloading GADM Level-2 administrative boundaries...\n")
adm2_sv <- geodata::gadm(country = "TUR", level = 2, path = dir_raw)
adm2_sf <- sf::st_as_sf(adm2_sv)

name_col <- intersect(c("NAME_2", "VARNAME_2", "NL_NAME_2"), names(adm2_sf))[1]
aoi_sf <- adm2_sf |>
  dplyr::filter(.data[[name_col]] %in% c("Ergani", "??ermik", "Cermik")) |>
  sf::st_make_valid() |>
  sf::st_transform(crs_utm)

aoi_union_sf <- aoi_sf |>
  dplyr::summarise(geometry = sf::st_union(geometry)) |>
  dplyr::mutate(study_area = "Ergani-Cermik Fold Belt")

aoi_buf_sf <- aoi_union_sf |> sf::st_buffer(dist = 3000) # 3 km buffer for hydrological continuity

gpkg_path <- file.path(dir_vec, "ergani_cermik_study_area.gpkg")
sf::st_write(aoi_sf,       gpkg_path, layer = "districts_utm37n", delete_dsn = TRUE, quiet = TRUE)
sf::st_write(aoi_union_sf, gpkg_path, layer = "aoi_union_utm37n", append = TRUE, quiet = TRUE)
sf::st_write(aoi_buf_sf,   gpkg_path, layer = "aoi_buffer_3km",   append = TRUE, quiet = TRUE)

area_tbl <- aoi_sf |>
  sf::st_drop_geometry() |>
  dplyr::select(District = dplyr::all_of(name_col)) |>
  dplyr::mutate(
    Area_km2 = round(as.numeric(sf::st_area(aoi_sf)) / 1e6, 2),
    Perimeter_km = round(as.numeric(sf::st_length(sf::st_cast(aoi_sf, "MULTILINESTRING"))) / 1e3, 2)
  )

# Figure 01: Location & Study Area Map
tur_adm1 <- sf::st_as_sf(geodata::gadm(country = "TUR", level = 1, path = dir_raw)) |>
  sf::st_transform(crs_utm)
diyarbakir_sf <- tur_adm1 |> dplyr::filter(NAME_1 == "Diyarbak??r" | NAME_1 == "Diyarbakir")

p_loc <- ggplot() +
  geom_sf(data = diyarbakir_sf, fill = "grey92", color = "grey50", linewidth = 0.5) +
  geom_sf(data = aoi_sf, aes(fill = .data[[name_col]]), color = "black", linewidth = 0.7, alpha = 0.8) +
  scale_fill_manual(values = c("#2b8cbe", "#f03b20"), name = "District") +
  coord_sf(crs = sf::st_crs(crs_utm)) +
  map_theme_base(
    "Location Map of the Ergani-Cermik Study Area",
    "Diyarbakir Province, Southeastern Turkiye | WGS 84 / UTM Zone 37N (EPSG:32637)"
  )
save_pub_fig(p_loc, "Fig01_Study_Area_Location_Map")

# ==============================================================================
# 3. SRTM DEM ACQUISITION & QUALITY CONTROL (STAGE 3)
# ==============================================================================
cat(">>> Stage 3: Downloading SRTM DEM (~30 m)...\n")
aoi_wgs_sf <- sf::st_transform(aoi_buf_sf, 4326)
dem_elev <- elevatr::get_elev_raster(locations = aoi_wgs_sf, z = 12, src = "aws", clip = "locations", verbose = FALSE)

dem_raw_utm <- terra::rast(dem_elev) |>
  terra::project(crs_utm, method = "bilinear") |>
  terra::crop(terra::vect(aoi_buf_sf), mask = TRUE)

raw_dem_path <- file.path(dir_ras, "01_DEM_raw_utm37n.tif")
terra::writeRaster(dem_raw_utm, raw_dem_path, overwrite = TRUE)

dem_qc <- data.frame(
  Parameter = c("CRS", "Cell_Width_m", "Cell_Height_m", "Min_Elev_m", "Max_Elev_m", "Mean_Elev_m", "SD_Elev_m", "NA_Cells"),
  Value = c(
    crs_utm,
    round(terra::res(dem_raw_utm)[1], 2),
    round(terra::res(dem_raw_utm)[2], 2),
    round(terra::global(dem_raw_utm, "min", na.rm = TRUE)[1, 1], 2),
    round(terra::global(dem_raw_utm, "max", na.rm = TRUE)[1, 1], 2),
    round(terra::global(dem_raw_utm, "mean", na.rm = TRUE)[1, 1], 2),
    round(terra::global(dem_raw_utm, "sd", na.rm = TRUE)[1, 1], 2),
    terra::global(dem_raw_utm, "isNA")[1, 1]
  )
)

# Helper to plot raster with district borders, north arrow & scale bar
plot_raster_map <- function(r_obj, fill_name, title_txt, sub_txt, palette_opt = "D", is_div = FALSE) {
  df <- as.data.frame(r_obj, xy = TRUE)
  names(df)[3] <- "val"
  p <- ggplot() +
    geom_raster(data = df, aes(x = x, y = y, fill = val)) +
    geom_sf(data = aoi_sf, fill = NA, color = "black", linewidth = 0.65) +
    coord_sf(crs = sf::st_crs(crs_utm)) +
    map_theme_base(title_txt, sub_txt)
  if (is_div) {
    p <- p + scale_fill_gradient2(low = "#2166ac", mid = "#f7f7f7", high = "#b2182b", midpoint = 0, name = fill_name, na.value = "transparent")
  } else {
    p <- p + scale_fill_viridis_c(option = palette_opt, name = fill_name, na.value = "transparent")
  }
  p
}

# ==============================================================================
# 4. DIGITAL TERRAIN ANALYSIS - 8 VARIABLES (STAGE 4)
# ==============================================================================
cat(">>> Stage 4: Computing 8 terrain variables from original DEM...\n")
slope_deg  <- terra::terrain(dem_raw_utm, v = "slope", unit = "degrees")
aspect_deg <- terra::terrain(dem_raw_utm, v = "aspect", unit = "degrees")
hillshade  <- terra::shade(
  terra::terrain(dem_raw_utm, v = "slope", unit = "radians"),
  terra::terrain(dem_raw_utm, v = "aspect", unit = "radians"),
  angle = 40, direction = 315
)
tpi_r <- terra::terrain(dem_raw_utm, v = "TPI")
tri_r <- terra::terrain(dem_raw_utm, v = "TRI")

w_rel <- matrix(1, nrow = 11, ncol = 11)
local_relief <- terra::focal(dem_raw_utm, w = w_rel, fun = function(x) max(x, na.rm = TRUE) - min(x, na.rm = TRUE))

curv_path <- file.path(dir_ras, "02_Total_Curvature.tif")
whitebox::wbt_total_curvature(dem = raw_dem_path, output = curv_path)
curv_r <- terra::rast(curv_path)

# Save all 8 terrain maps
save_pub_fig(plot_raster_map(dem_raw_utm, "Elevation (m)", "Digital Elevation Model (SRTM ~30 m)", "Ergani-Cermik Fold Belt, SE Turkiye", "E"), "Fig02_Elevation_Map")
save_pub_fig(plot_raster_map(slope_deg,   "Slope (deg)",   "Slope Distribution Map",             "Derived from unconditioned DEM", "B"), "Fig03_Slope_Map")
save_pub_fig(plot_raster_map(aspect_deg,  "Aspect (deg)",  "Aspect (Slope Orientation) Map",     "0/360?? = North, 90?? = East, 180?? = South, 270?? = West", "H"), "Fig04_Aspect_Map")
save_pub_fig(plot_raster_map(hillshade,   "Shade",         "Hillshade Relief Map",               "Solar azimuth: 315??, altitude: 40??", "G"), "Fig05_Hillshade_Map")
save_pub_fig(plot_raster_map(tpi_r,       "TPI",           "Topographic Position Index (TPI)",   "Positive = ridges, Negative = valleys", is_div = TRUE), "Fig06_TPI_Map")
save_pub_fig(plot_raster_map(tri_r,       "TRI (m)",       "Terrain Ruggedness Index (TRI)",     "Surface heterogeneity indicator", "A"), "Fig07_TRI_Map")
save_pub_fig(plot_raster_map(local_relief,"Relief (m)",    "Local Relief Map (11x11 Window)",    "Max - Min elevation difference", "C"), "Fig08_Local_Relief_Map")
save_pub_fig(plot_raster_map(curv_r,      "Curvature",     "Total Surface Curvature Map",        "WhiteboxTools total curvature", is_div = TRUE), "Fig09_Curvature_Map")

# Terrain Summary Table
terrain_vars <- list(Elevation = dem_raw_utm, Slope = slope_deg, Aspect = aspect_deg, TPI = tpi_r, TRI = tri_r, Local_Relief = local_relief, Curvature = curv_r)
terrain_summary <- purrr::imap_dfr(terrain_vars, function(r, nm) {
  data.frame(
    Variable = nm,
    Min  = round(terra::global(r, "min",  na.rm = TRUE)[1, 1], 3),
    Mean = round(terra::global(r, "mean", na.rm = TRUE)[1, 1], 3),
    SD   = round(terra::global(r, "sd",   na.rm = TRUE)[1, 1], 3),
    Max  = round(terra::global(r, "max",  na.rm = TRUE)[1, 1], 3)
  )
})

# ==============================================================================
# 5. HYDROLOGICAL MODELING (STAGE 5)
# ==============================================================================
cat(">>> Stage 5: Hydrological conditioning & flow modeling...\n")
breached_path <- file.path(dir_ras, "03_DEM_breached.tif")
filled_path   <- file.path(dir_ras, "04_DEM_hydro_filled.tif")
d8_path       <- file.path(dir_ras, "05_Flow_D8_pointer.tif")
fac_path      <- file.path(dir_ras, "06_Flow_Acc_cells.tif")

whitebox::wbt_breach_depressions_least_cost(dem = raw_dem_path, output = breached_path, dist = 15, fill = TRUE)
whitebox::wbt_fill_depressions(dem = breached_path, output = filled_path)
whitebox::wbt_d8_pointer(dem = filled_path, output = d8_path)
whitebox::wbt_fd8_flow_accumulation(dem = filled_path, output = fac_path, out_type = "cells")

d8_r  <- terra::rast(d8_path)
fac_r <- terra::rast(fac_path)
fac_log_r <- log10(fac_r + 1)

save_pub_fig(plot_raster_map(d8_r,      "D8 Code",      "D8 Flow Direction Map",           "WhiteboxTools D8 pointer", "D"), "Fig10_Flow_Direction_D8")
save_pub_fig(plot_raster_map(fac_log_r, "log10(Cells)", "Flow Accumulation Map (Log10)",   "FD8 contributing cells", "G"), "Fig11_Flow_Accumulation_Log10")

# ==============================================================================
# 6. DRAINAGE NETWORK EXTRACTION & STRAHLER ORDER (STAGE 6)
# ==============================================================================
cat(">>> Stage 6: Threshold sensitivity test & Strahler stream ordering...\n")
thresholds <- c(500, 1000, 2500, 5000)
total_area_km2 <- sum(area_tbl$Area_km2, na.rm = TRUE)

thresh_tbl <- purrr::map_dfr(thresholds, function(th) {
  out_st <- file.path(dir_ras, sprintf("streams_th_%d.tif", th))
  whitebox::wbt_extract_streams(flow_accum = fac_path, output = out_st, threshold = th)
  sr <- terra::rast(out_st)
  n_cells <- terra::global(!is.na(sr) & sr > 0, "sum", na.rm = TRUE)[1, 1]
  est_len_km <- (n_cells * terra::res(sr)[1]) / 1e3
  data.frame(Threshold_Cells = th, Est_Length_km = round(est_len_km, 2), Est_Dd_km_km2 = round(est_len_km / total_area_km2, 3))
})

best_th <- 1000
streams_best_path <- file.path(dir_ras, sprintf("streams_th_%d.tif", best_th))
strahler_path     <- file.path(dir_ras, "07_Strahler_Order.tif")
streams_vec_path  <- file.path(dir_vec, "streams_strahler_utm37n.shp")

whitebox::wbt_strahler_stream_order(d8_pointer = d8_path, streams = streams_best_path, output = strahler_path)
whitebox::wbt_raster_streams_to_vector(streams = strahler_path, d8_pointer = d8_path, output = streams_vec_path)

streams_sf <- sf::st_read(streams_vec_path, quiet = TRUE) |> sf::st_set_crs(crs_utm)
streams_sf$length_km <- as.numeric(sf::st_length(streams_sf)) / 1e3

p_strahler <- ggplot() +
  geom_sf(data = aoi_sf, fill = "grey95", color = "black", linewidth = 0.7) +
  geom_sf(data = streams_sf, aes(color = factor(STRM_VAL), linewidth = as.numeric(STRM_VAL))) +
  scale_color_viridis_d(option = "C", name = "Strahler Order") +
  scale_linewidth(range = c(0.25, 1.3), guide = "none") +
  coord_sf(crs = sf::st_crs(crs_utm)) +
  map_theme_base("Drainage Network & Strahler Stream Order", paste0("Flow accumulation threshold = ", best_th, " cells"))
save_pub_fig(p_strahler, "Fig12_Strahler_Drainage_Network")

# Stream Orientation (Azimuth & Rose Diagram)
coords_mat <- sf::st_coordinates(streams_sf)
az_deg <- (atan2(diff(coords_mat[, 1]), diff(coords_mat[, 2])) * 180 / pi) %% 360
az_df  <- data.frame(azimuth = az_deg[is.finite(az_deg)])
az_circ <- circular::circular(az_df$azimuth, units = "degrees", template = "geographics")
circ_summary <- data.frame(
  Mean_Azimuth_deg = round(as.numeric(circular::mean.circular(az_circ, na.rm = TRUE)), 2),
  Rho_Concentration = round(as.numeric(circular::rho.circular(az_circ, na.rm = TRUE)), 3)
)

p_rose <- ggplot(az_df, aes(x = azimuth)) +
  geom_histogram(binwidth = 15, boundary = 0, fill = "#2b8cbe", color = "white", alpha = 0.85) +
  coord_polar(start = 0) +
  scale_x_continuous(breaks = c(0, 90, 180, 270), labels = c("N (0??)", "E (90??)", "S (180??)", "W (270??)")) +
  labs(title = "Drainage Network Orientation (Rose Diagram)",
       subtitle = paste0("Mean Azimuth = ", circ_summary$Mean_Azimuth_deg, "?? | Rho = ", circ_summary$Rho_Concentration),
       x = NULL, y = "Segment Frequency") +
  theme_minimal(base_size = 11) +
  theme(plot.title = element_text(face = "bold"))
save_pub_fig(p_rose, "Fig13_Stream_Orientation_Rose_Diagram", w = 7, h = 6.5)

# ==============================================================================
# 7. SUB-BASIN DELINEATION (STAGE 7)
# ==============================================================================
cat(">>> Stage 7: Delineating sub-basins...\n")
basin_path <- file.path(dir_ras, "08_Subbasins_unnested.tif")
whitebox::wbt_unnest_basins(d8_pointer = d8_path, output = basin_path)
basins_r <- terra::rast(basin_path)

basins_poly <- terra::as.polygons(basins_r, dissolve = TRUE) |>
  sf::st_as_sf() |>
  dplyr::mutate(basin_id = dplyr::row_number(), Area_km2 = as.numeric(sf::st_area(geometry)) / 1e6) |>
  dplyr::arrange(dplyr::desc(Area_km2)) |>
  dplyr::slice_head(n = 8) |>
  dplyr::mutate(basin_id = dplyr::row_number())

basins_poly$Perim_km <- as.numeric(sf::st_length(sf::st_cast(basins_poly, "MULTILINESTRING"))) / 1e3
sf::st_write(basins_poly, file.path(dir_vec, "subbasins_top8_utm37n.gpkg"), delete_dsn = TRUE, quiet = TRUE)

p_basins <- ggplot() +
  geom_sf(data = basins_poly, aes(fill = factor(basin_id)), alpha = 0.65, color = "black", linewidth = 0.6) +
  geom_sf(data = aoi_sf, fill = NA, color = "red", linetype = "dashed", linewidth = 0.7) +
  geom_sf_label(data = sf::st_centroid(basins_poly), aes(label = paste0("SB-", basin_id)), size = 3.2, fontface = "bold") +
  scale_fill_brewer(palette = "Set2", name = "Sub-basin") +
  coord_sf(crs = sf::st_crs(crs_utm)) +
  map_theme_base("Delineated Sub-basins (Top 8 Selected)", "Solid black = Sub-basin boundary | Dashed red = District boundary")
save_pub_fig(p_basins, "Fig14_Selected_Subbasins_Map")

# ==============================================================================
# 8. DRAINAGE NETWORK MORPHOMETRY (STAGE 8)
# ==============================================================================
cat(">>> Stage 8: Computing basin morphometry...\n")
streams_in_basins <- sf::st_intersection(sf::st_make_valid(streams_sf), dplyr::select(basins_poly, basin_id))
streams_in_basins$seg_len_km <- as.numeric(sf::st_length(streams_in_basins)) / 1e3

rb_tbl <- streams_in_basins |>
  sf::st_drop_geometry() |>
  dplyr::count(basin_id, STRM_VAL, name = "Nu") |>
  dplyr::arrange(basin_id, STRM_VAL) |>
  dplyr::group_by(basin_id) |>
  dplyr::mutate(Rb = Nu / dplyr::lead(Nu)) |>
  dplyr::summarise(Mean_Rb = mean(Rb, na.rm = TRUE), .groups = "drop")

morph_tbl <- basins_poly |>
  sf::st_drop_geometry() |>
  dplyr::rowwise() |>
  dplyr::mutate(
    Stream_Number = sum(streams_in_basins$basin_id == basin_id),
    Total_Length_km = sum(streams_in_basins$seg_len_km[streams_in_basins$basin_id == basin_id], na.rm = TRUE),
    Drainage_Density = Total_Length_km / Area_km2,
    Stream_Frequency = Stream_Number / Area_km2,
    Drainage_Texture = Stream_Number / Perim_km,
    Form_Factor = Area_km2 / ((sqrt(Area_km2) * 1.25)^2),
    Relief_m = {
      vals <- terra::extract(dem_raw_utm, terra::vect(basins_poly[basins_poly$basin_id == basin_id, ]))[, 2]
      max(vals, na.rm = TRUE) - min(vals, na.rm = TRUE)
    }
  ) |>
  dplyr::ungroup() |>
  dplyr::left_join(rb_tbl, by = "basin_id")

# ==============================================================================
# 9. VALLEY MORPHOMETRY & PROFILES (STAGE 9)
# ==============================================================================
cat(">>> Stage 9: Extracting valley profiles along main channels...\n")
main_lines <- streams_in_basins |>
  dplyr::filter(seg_len_km >= 2) |>
  dplyr::group_by(basin_id) |>
  dplyr::slice_max(seg_len_km, n = 1, with_ties = FALSE) |>
  dplyr::ungroup()

long_profiles <- purrr::map_dfr(seq_len(nrow(main_lines)), function(i) {
  ln <- main_lines[i, ]
  pts <- sf::st_line_sample(ln, density = 1 / 500) |> sf::st_cast("POINT")
  if (length(pts) < 3) return(NULL)
  elev_vals  <- terra::extract(dem_raw_utm, terra::vect(pts))[, 2]
  slope_vals <- terra::extract(slope_deg,   terra::vect(pts))[, 2]
  data.frame(
    basin_id = paste0("SB-", ln$basin_id),
    dist_km = seq(0, by = 0.5, length.out = length(pts)),
    elev_m = elev_vals,
    slope_deg = slope_vals
  )
})

p_valley_slope <- ggplot(long_profiles, aes(x = basin_id, y = slope_deg, fill = basin_id)) +
  geom_boxplot(alpha = 0.75, outlier.alpha = 0.4) +
  scale_fill_brewer(palette = "Set2") +
  labs(title = "Valley-Floor Slope Variability Across Sub-basins", x = "Sub-basin", y = "Slope (degrees)") +
  theme_minimal(base_size = 11) +
  theme(legend.position = "none", plot.title = element_text(face = "bold"))
save_pub_fig(p_valley_slope, "Fig15_Valley_Slope_Comparison")

# ==============================================================================
# 10. ASYMMETRY (AF) & TRANSVERSE SYMMETRY (T) (STAGE 10)
# ==============================================================================
cat(">>> Stage 10: Computing AF and T morphometric indicators...\n")
af_tbl <- purrr::map_dfr(seq_len(nrow(basins_poly)), function(i) {
  b <- basins_poly[i, ]
  bb <- sf::st_bbox(b)
  mid_x <- (bb["xmin"] + bb["xmax"]) / 2
  right_p <- sf::st_crop(b, sf::st_bbox(c(xmin = mid_x, ymin = bb["ymin"], xmax = bb["xmax"], ymax = bb["ymax"])))
  ar <- as.numeric(sf::st_area(right_p)) / 1e6
  af <- 100 * (ar / b$Area_km2)
  ch <- main_lines[main_lines$basin_id == b$basin_id, ]
  da <- if (nrow(ch) > 0) abs(sf::st_coordinates(sf::st_centroid(ch))[1] - mid_x) else NA_real_
  dd <- (bb["xmax"] - bb["xmin"]) / 2
  t_val <- if (!is.na(da) && dd > 0) da / dd else NA_real_
  data.frame(basin_id = b$basin_id, AF = round(af, 2), T_factor = round(t_val, 3))
})

p_af <- ggplot(af_tbl, aes(x = factor(basin_id), y = AF, fill = AF > 50)) +
  geom_col(width = 0.65, color = "black") +
  geom_hline(yintercept = 50, linetype = "dashed", color = "red", linewidth = 0.8) +
  scale_fill_manual(values = c("#4575b4", "#d73027"), name = "Tilting Bias", labels = c("AF <= 50", "AF > 50")) +
  labs(title = "Asymmetry Factor (AF) by Sub-basin", subtitle = "Reference dashed line at AF = 50 (symmetric basin)", x = "Sub-basin ID", y = "AF") +
  theme_minimal(base_size = 11) +
  theme(plot.title = element_text(face = "bold"))
save_pub_fig(p_af, "Fig16_Asymmetry_Factor_AF")

# ==============================================================================
# 11 & 12. LONGITUDINAL PROFILES & SL INDEX (STAGES 11-12)
# ==============================================================================
cat(">>> Stages 11-12: Computing longitudinal profiles and SL index...\n")
p_long <- ggplot(long_profiles, aes(x = dist_km, y = elev_m, color = basin_id)) +
  geom_line(linewidth = 0.9) +
  scale_color_brewer(palette = "Dark2", name = "Sub-basin") +
  labs(title = "Longitudinal River Profiles - Main Channels", x = "Distance Along Channel (km)", y = "Elevation (m a.s.l.)") +
  theme_minimal(base_size = 11) +
  theme(plot.title = element_text(face = "bold"))
save_pub_fig(p_long, "Fig17_Longitudinal_River_Profiles")

sl_tbl <- long_profiles |>
  dplyr::group_by(basin_id) |>
  dplyr::arrange(dist_km) |>
  dplyr::mutate(
    dH_m = abs(elev_m - dplyr::lag(elev_m)),
    dL_m = (dist_km - dplyr::lag(dist_km)) * 1000,
    L_m  = dist_km * 1000,
    SL_Index = round((dH_m / dL_m) * L_m, 2)
  ) |>
  dplyr::filter(!is.na(SL_Index), is.finite(SL_Index)) |>
  dplyr::ungroup()

p_sl <- ggplot(sl_tbl, aes(x = dist_km, y = SL_Index, color = basin_id)) +
  geom_line(linewidth = 0.85) +
  geom_point(size = 1.2, alpha = 0.7) +
  scale_color_brewer(palette = "Dark2", name = "Sub-basin") +
  labs(title = "Stream Length-Gradient (SL) Index Distribution", x = "Distance from Headwater (km)", y = "SL Index") +
  theme_minimal(base_size = 11) +
  theme(plot.title = element_text(face = "bold"))
save_pub_fig(p_sl, "Fig18_SL_Index_Profiles")

# ==============================================================================
# 13. STATISTICAL ANALYSIS: CORRELATION, PCA, CLUSTERING (STAGE 13)
# ==============================================================================
cat(">>> Stage 13: Running Correlation, PCA, and Hierarchical Clustering...\n")
final_df <- morph_tbl |>
  dplyr::left_join(af_tbl, by = "basin_id") |>
  dplyr::mutate(Basin_Label = paste0("SB-", basin_id))

num_mat <- final_df |>
  dplyr::select(Area_km2, Perim_km, Drainage_Density, Stream_Frequency, Drainage_Texture, Relief_m, Mean_Rb, AF, T_factor) |>
  tidyr::drop_na()
rownames(num_mat) <- final_df$Basin_Label[seq_len(nrow(num_mat))]

cor_pearson  <- cor(num_mat, method = "pearson")
cor_spearman <- cor(num_mat, method = "spearman")

# Save Correlation Matrix Plot
png(file.path(dir_png, "Fig19_Correlation_Matrix_Pearson.png"), width = 2200, height = 2000, res = 300)
corrplot::corrplot(cor_pearson, method = "color", type = "upper", addCoef.col = "black",
                   tl.col = "black", tl.srt = 45, number.cex = 0.75,
                   title = "Pearson Correlation Matrix of Morphometric Variables", mar = c(0, 0, 2, 0))
dev.off()
tiff(file.path(dir_tiff, "Fig19_Correlation_Matrix_Pearson.tiff"), width = 2200, height = 2000, res = 300, compression = "lzw")
corrplot::corrplot(cor_pearson, method = "color", type = "upper", addCoef.col = "black",
                   tl.col = "black", tl.srt = 45, number.cex = 0.75,
                   title = "Pearson Correlation Matrix of Morphometric Variables", mar = c(0, 0, 2, 0))
dev.off()

# PCA & Dendrogram
pca_res <- prcomp(num_mat, center = TRUE, scale. = TRUE)
p_pca <- factoextra::fviz_pca_biplot(pca_res, repel = TRUE, col.var = "#b2182b", col.ind = "#2166ac") +
  labs(title = "PCA Biplot of Sub-basin Morphometry")
save_pub_fig(p_pca, "Fig20_PCA_Biplot", w = 8, h = 6.5)

hc_res <- hclust(dist(scale(num_mat)), method = "ward.D2")
p_hc <- factoextra::fviz_dend(hc_res, k = 3, cex = 0.85, rect = TRUE, main = "Hierarchical Clustering Dendrogram (Ward.D2)")
save_pub_fig(p_hc, "Fig21_Hierarchical_Clustering_Dendrogram", w = 8, h = 5.5)

# ==============================================================================
# EXPORT ALL RESULTS TO A SINGLE EXCEL WORKBOOK
# ==============================================================================
cat(">>> Exporting structured Excel workbook...\n")
wb <- openxlsx::createWorkbook()
add_sheet <- function(nm, df, rn = FALSE) {
  openxlsx::addWorksheet(wb, nm)
  openxlsx::writeData(wb, nm, df, rowNames = rn)
}

add_sheet("01_AOI_Areas", area_tbl)
add_sheet("02_DEM_QC", dem_qc)
add_sheet("03_Terrain_Summary", terrain_summary)
add_sheet("04_Threshold_Test", thresh_tbl)
add_sheet("05_Circular_Summary", circ_summary)
add_sheet("06_Basin_Morphometry_AF_T", final_df)
add_sheet("07_Longitudinal_Profiles", long_profiles)
add_sheet("08_SL_Index", sl_tbl)
add_sheet("09_Corr_Pearson", round(cor_pearson, 4), rn = TRUE)
add_sheet("10_Corr_Spearman", round(cor_spearman, 4), rn = TRUE)

xlsx_path <- file.path(dir_tbl, "Ergani_Cermik_Geomorphometry_Results.xlsx")
openxlsx::saveWorkbook(wb, xlsx_path, overwrite = TRUE)

cat("\n============================================================\n")
cat("COMPLETED SUCCESSFULLY!\n")
cat("All maps, figures (PNG + TIFF), and Excel workbook saved in:\n", out_root, "\n")
cat("============================================================\n")

# Open the new output folder automatically in Windows Explorer
if (.Platform$OS.type == "windows") {
  shell.exec(normalizePath(out_root))
}