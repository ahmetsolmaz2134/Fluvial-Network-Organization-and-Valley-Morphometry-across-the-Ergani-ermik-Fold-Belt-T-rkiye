# Fluvial Network Organization and Valley Morphometry across the Ergani–Çermik Fold Belt, Southeastern Türkiye

**Author:** Ahmet Solmaz  
**Research Field:** Geomorphology | Structural Geomorphology | Fluvial Geomorphology | GIS | Remote Sensing  
**Study Area:** Ergani–Çermik Region, Diyarbakır, Türkiye  
**Primary Data:** Digital Elevation Model (DEM)  
**Target Spatial Resolution:** Approximately 30 m  
**Analysis Environment:** R / RStudio  
**GIS Software:** R-based GIS workflow  
**Research Period:** DEM-based geomorphometric assessment

---

## 1. Introduction

The Ergani–Çermik region of southeastern Türkiye is situated within the tectonically complex fold-and-thrust belt of southeastern Anatolia. Its landscape is characterized by contrasting relief units, folded structures, dissected slopes, river valleys and drainage systems.

The geomorphological development of this region has been associated with the interaction of tectonic, fluvial and volcanic processes. Previous geographical research has emphasized the importance of structural landforms, the Ergani Basin, the Çermik Anticline, the Sallar Depression and the historical drainage organization of the region.

However, the quantitative investigation of drainage-network geometry, valley morphology and terrain organization provides an additional opportunity to examine the spatial expression of these geomorphological characteristics.

This research proposes a DEM-based quantitative assessment of fluvial network organization and valley morphology across the Ergani–Çermik Fold Belt.

The study will integrate terrain analysis, drainage-network extraction, longitudinal river profiles, valley morphometry and spatial statistical techniques within a reproducible R-based GIS environment.

The principal aim is to investigate how drainage networks and valley forms are spatially organized across a structurally complex geomorphological landscape.

## 2. Research Objectives

The main objective is to investigate the spatial organization of drainage networks and the morphometric characteristics of valleys in the Ergani–Çermik region.

The specific objectives are:

1. To characterize the regional topographic configuration using a 30 m Digital Elevation Model.
2. To extract and classify the drainage network using DEM-based hydrological modelling.
3. To examine the spatial relationship between drainage-network orientation and regional terrain organization.
4. To quantify drainage-network geometry and basin morphometry.
5. To investigate longitudinal river-profile characteristics and channel-gradient variations.
6. To identify potential drainage asymmetry and topographic anomalies.
7. To evaluate valley cross-sectional morphology and relative valley dimensions.
8. To compare geomorphometric characteristics among selected subcatchments.
9. To investigate whether the observed spatial patterns are consistent with the known structural and fluvial context of the region.

## 3. Research Questions

The study will address the following questions:

- How is the drainage network spatially organized across the Ergani–Çermik Fold Belt?
- Do drainage-network orientations show systematic spatial relationships with the regional topographic configuration?
- How do valley dimensions and cross-sectional characteristics vary across the study area?
- What differences exist in the longitudinal profiles of selected drainage channels?
- Where do significant channel-gradient changes occur?
- Do drainage asymmetry and topographic indicators reveal spatially organized geomorphometric anomalies?
- Can multivariate analysis identify distinct geomorphometric groups among the selected subcatchments?
- To what extent can DEM-derived evidence contribute to the interpretation of regional fluvial geomorphology?

## 4. Study Area

The study area covers the Ergani–Çermik region of Diyarbakır Province, southeastern Türkiye.

The geographical framework will include selected terrain units and drainage systems associated with the Ergani Basin, Çermik surroundings and the intervening folded landscape.

The study boundary will be generated using openly accessible administrative boundaries and a reproducible spatial selection procedure in R.

The final study extent will be adjusted according to:

- Regional drainage organization.
- Topographic continuity.
- DEM coverage.
- Hydrological connectivity.
- Computational limitations.

The analysis will focus on selected drainage systems and subcatchments rather than attempting to process an unnecessarily large regional DEM at once.

## 5. Data Sources

All primary datasets will be retrieved programmatically using R.

| Dataset | Source | Application |
|---|---|---|
| Digital Elevation Model | NASA SRTM | Terrain and valley analysis |
| Administrative boundaries | GADM | Study-area definition |
| River network reference | HydroRIVERS / OpenStreetMap | Drainage validation |
| Hydrological reference | HydroSHEDS | Drainage comparison |
| Geological context (optional) | Public geological data | Regional interpretation |

### 5.1 Digital Elevation Model

The primary elevation dataset will be the Shuttle Radar Topography Mission (SRTM) DEM.

The target spatial resolution will be approximately 30 m.

The DEM will be acquired through R-based data-access procedures.

Preprocessing operations will include:

- Spatial cropping.
- Projection transformation.
- Raster quality inspection.
- No-data assessment.
- Hydrological conditioning.
- Depression filling.
- Flow-direction calculation.
- Flow-accumulation calculation.

The original DEM will be retained separately from the hydrologically conditioned DEM.

This distinction is necessary because hydrological conditioning may modify elevation values and should not influence the original terrain-morphometry measurements.

### 5.2 Reference Hydrography

Open hydrographic datasets will be used to assess the spatial consistency of DEM-derived drainage networks.

The reference network will not automatically replace the DEM-derived drainage network.

Differences between the datasets will be evaluated in relation to:

- Spatial resolution.
- Channel representation.
- Drainage initiation thresholds.
- Source-data characteristics.
- Positional accuracy.

### 5.3 Geological Context

Available geological information may be incorporated as supplementary evidence where suitable public datasets can be obtained.

Geological boundaries will not be inferred solely from the DEM.

Where geological data are unavailable, interpretations concerning folds, faults and lithological controls will be restricted to published regional literature and geomorphometric evidence.

## 6. Methodological Framework

The research will be conducted through twelve analytical stages.

### Stage 1. Data Acquisition and Study-Area Preparation

The first stage will establish the reproducible spatial framework.

Procedures:

- Download administrative boundaries.
- Identify the Ergani and Çermik study region.
- Define the analysis boundary.
- Retrieve the SRTM DEM.
- Reproject all spatial datasets.
- Inspect raster resolution and data quality.
- Prepare the study-area DEM.

### Stage 2. Digital Terrain Analysis

The principal terrain variables will be derived from the original DEM.

The following parameters will be calculated:

| Variable | Purpose |
|---|---|
| Elevation | Regional altitude distribution |
| Slope | Surface inclination |
| Aspect | Slope orientation |
| Hillshade | Terrain visualization |
| Local relief | Relative elevation differences |
| Terrain Ruggedness Index | Surface irregularity |
| Topographic Position Index | Relative topographic position |
| Curvature | Terrain-shape characteristics |

Curvature analysis will include appropriate smoothing and scale considerations to reduce sensitivity to DEM noise.

### Stage 3. Hydrological Conditioning and Flow Modelling

The DEM will be prepared for drainage-network extraction.

The following procedures will be performed:

- Depression identification.
- Depression filling.
- Flow-direction modelling.
- Flow-accumulation calculation.
- Drainage initiation threshold testing.
- Hydrological connectivity assessment.

Multiple drainage thresholds will be evaluated to investigate how channel density and network configuration respond to extraction parameters.

### Stage 4. Drainage Network Extraction

The drainage network will be extracted from the flow-accumulation raster.

The resulting drainage channels will be classified using the Strahler stream-ordering system.

The analysis will include:

- Stream-order distribution.
- Stream-segment number.
- Total stream length.
- Mean stream length.
- Drainage-network density.
- Drainage orientation.
- Drainage junction distribution.

The extracted network will be compared with available reference hydrography.

### Stage 5. Drainage Network Orientation Analysis

Drainage orientation will be examined to investigate the spatial organization of channel systems.

The analysis will include:

- Channel-segment azimuth.
- Direction-frequency distributions.
- Circular statistical summaries.
- Orientation differences between subcatchments.
- Spatial variation in drainage directions.

Circular statistics will be used because azimuth is a directional variable.

Orientation patterns will be interpreted as geomorphometric observations rather than direct evidence of fault or fold orientations.

### Stage 6. Subcatchment Delineation

Selected subcatchments will be automatically delineated using DEM-derived flow directions.

The procedure will include:

- Outlet identification.
- Flow-path inspection.
- Catchment boundary generation.
- Basin area calculation.
- Basin perimeter calculation.
- Hydrological connectivity checks.

Subcatchments will be selected according to consistent spatial and hydrological criteria.

### Stage 7. Valley Morphometric Analysis

Valley morphology will be evaluated using DEM-derived terrain profiles.

The analysis will include:

- Valley-floor width.
- Valley-side slope.
- Relative valley depth.
- Cross-sectional elevation profiles.
- Valley-width-to-depth relationships.
- Valley asymmetry.
- Cross-sectional morphological variability.

Cross-sections will be generated at reproducible intervals along selected drainage corridors.

Valley-floor boundaries will be estimated using explicit topographic criteria and manually checked where necessary.

### Stage 8. Drainage Asymmetry and Morphometric Indicators

The study will calculate selected geomorphometric indicators.

These will include:

**Asymmetry Factor (AF)**

\[
AF = 100 \times \frac{A_r}{A_t}
\]

Where:

- \(A_r\): Area of the right side of the basin relative to the downstream direction.
- \(A_t\): Total basin area.

**Transverse Topographic Symmetry Factor (T)**

\[
T = \frac{D_a}{D_d}
\]

Where:

- \(D_a\): Distance between the basin midline and the active channel.
- \(D_d\): Distance between the basin midline and the basin divide.

**Bifurcation Ratio (Rb)**

\[
R_b = \frac{N_u}{N_{u+1}}
\]

Where:

- \(N_u\): Number of streams of order \(u\).
- \(N_{u+1}\): Number of streams of the next higher order.

These indicators will be evaluated together with the regional terrain configuration.

They will not be interpreted independently as definitive evidence of active tectonics.

### Stage 9. Longitudinal River Profile Analysis

Longitudinal profiles will be extracted for selected drainage channels.

The following parameters will be evaluated:

- Channel length.
- Source elevation.
- Outlet elevation.
- Total elevation drop.
- Channel gradient.
- Local slope variations.
- Profile concavity.
- Potential knickpoint locations.

Channel-gradient changes will be identified using reproducible profile-analysis procedures.

Potential knickpoints will be treated as geomorphological features requiring further verification, rather than automatic indicators of tectonic activity.

### Stage 10. Stream Length–Gradient Analysis

The Stream Length–Gradient (SL) index will be calculated for selected drainage channels.

\[
SL = \left(\frac{\Delta H}{\Delta L}\right)L
\]

Where:

- \(\Delta H\): Elevation difference along the selected channel segment.
- \(\Delta L\): Length of the selected channel segment.
- \(L\): Distance from the channel head to the midpoint of the selected segment.

The spatial distribution of SL values will be compared with channel profiles and local relief.

Interpretation will account for the effects of lithology, channel geometry, DEM resolution and drainage-network extraction.

### Stage 11. Comparative Statistical Analysis

The geomorphometric properties of the selected subcatchments will be compared using:

- Descriptive statistics.
- Pearson correlation.
- Spearman rank correlation.
- Circular statistical analysis.
- Principal Component Analysis (PCA).
- Hierarchical Cluster Analysis.
- Standardized morphometric comparisons.

PCA will identify the principal dimensions of geomorphometric variability.

Hierarchical clustering will identify groups of subcatchments with similar terrain and drainage characteristics.

Correlated parameters will be examined to reduce redundancy in the interpretation.

### Stage 12. Integrated Geomorphological Interpretation

The final stage will integrate the results of terrain, drainage, valley and statistical analyses.

The interpretation will focus on:

- Regional drainage organization.
- Valley morphology.
- Topographic contrasts.
- Channel-profile characteristics.
- Drainage asymmetry.
- Spatially distributed geomorphometric anomalies.
- Relationships with the published structural and geomorphological context.

The conclusions will distinguish between directly measured geomorphometric properties and interpretations that require independent geological or field evidence.

## 7. R Packages and Computational Environment

The complete workflow will be conducted in RStudio.

| Package | Application |
|---|---|
| terra | Raster processing |
| sf | Vector spatial analysis |
| elevatr | DEM acquisition |
| geodata | Geographic boundary acquisition |
| whitebox | Hydrological and terrain processing |
| exactextractr | Zonal raster statistics |
| dplyr | Data manipulation |
| tidyr | Data organization |
| ggplot2 | Scientific visualization |
| ggspatial | Cartographic production |
| circular | Directional statistics |
| factoextra | PCA and clustering visualization |
| corrplot | Correlation analysis |
| units | Spatial measurement management |

The workflow will not require ArcGIS, QGIS or Google Earth Engine.

## 8. Expected Research Outputs

The project will generate a reproducible collection of maps, figures, statistical tables and derived spatial datasets.

### 8.1 Terrain Analysis

- Regional elevation map.
- Slope distribution map.
- Aspect map.
- Hillshade map.
- Terrain ruggedness map.
- Topographic position map.
- Curvature maps.
- Local relief map.

### 8.2 Drainage Network Analysis

- Extracted drainage network.
- Strahler stream-order map.
- Drainage orientation map.
- Stream-order frequency plots.
- Drainage density map.
- Subcatchment boundary map.

### 8.3 Valley Morphometry

- Valley cross-sectional profiles.
- Valley width and depth comparisons.
- Valley asymmetry maps.
- Cross-sectional terrain comparisons.
- Relative valley-depth distributions.

### 8.4 River Profile Analysis

- Longitudinal river profiles.
- Comparative channel profiles.
- Channel-gradient distributions.
- Stream Length–Gradient index plots.
- Potential knickpoint screening maps.

### 8.5 Statistical Analysis

- Correlation matrices.
- PCA biplots.
- Explained-variance plots.
- Hierarchical clustering dendrograms.
- Comparative morphometric tables.
- Drainage orientation frequency diagrams.

All figures will be generated with consistent scientific cartographic standards.

## 9. Scientific Contribution

The main contribution of this research is the quantitative reassessment of drainage-network organization and valley morphology across the Ergani–Çermik Fold Belt.

Previous regional geomorphological studies have described the structural and fluvial development of this landscape.

The present research will complement that geographical framework through a reproducible DEM-based analytical approach.

In particular, the integration of drainage orientation, valley cross-sections, longitudinal profiles, drainage asymmetry and multivariate geomorphometric analysis will provide a systematic description of spatial variations in the regional fluvial landscape.

The project will also establish a transferable R-based workflow for the quantitative analysis of structurally complex drainage systems.

The research does not assume that every geomorphometric anomaly represents tectonic activity. Instead, it aims to identify spatial patterns that can be evaluated in relation to regional geological and geomorphological evidence.

## 10. Quality Control and Limitations

Several methodological limitations will be explicitly considered.

1. A 30 m DEM cannot resolve all narrow valleys, small channels and minor landforms.
2. Drainage-network extraction depends on the selected contributing-area threshold.
3. Hydrological conditioning may modify original elevation values.
4. Channel orientation can be influenced by topography, lithology and drainage-network hierarchy.
5. Valley cross-section measurements depend on transect placement and valley-floor identification.
6. Stream Length–Gradient anomalies may have several possible geomorphological explanations.
7. DEM-derived indicators alone cannot establish active faulting or tectonic uplift.
8. Independent geological information and field observations will be necessary for stronger causal interpretations.

Sensitivity analysis will be conducted for drainage thresholds, profile sampling intervals and terrain-processing parameters.

## 11. Reproducibility and Repository Structure

The repository will be organized into independent R scripts.

```text
Ergani-Cermik-Fluvial-Geomorphology/
│
├── README.md
│
├── R/
│   ├── 01_package_installation.R
│   ├── 02_data_acquisition.R
│   ├── 03_study_area_preparation.R
│   ├── 04_dem_preprocessing.R
│   ├── 05_terrain_analysis.R
│   ├── 06_hydrological_modelling.R
│   ├── 07_drainage_network_extraction.R
│   ├── 08_subcatchment_delineation.R
│   ├── 09_drainage_orientation.R
│   ├── 10_valley_morphometry.R
│   ├── 11_drainage_asymmetry.R
│   ├── 12_longitudinal_profiles.R
│   ├── 13_stream_length_gradient.R
│   ├── 14_statistical_analysis.R
│   └── 15_final_visualization.R
│
├── data/
│   ├── raw/
│   ├── processed/
│   └── derived/
│
├── results/
│   ├── figures/
│   ├── maps/
│   └── tables/
│
└── documentation/
    ├── methodology.md
    └── data_sources.md
```

Large raster datasets will not be committed unnecessarily to GitHub.

The repository will preserve the scripts, processing parameters, metadata, derived tables and selected scientific figures.

## 12. Conclusion

This research will investigate the spatial organization of fluvial networks and valley morphology across the Ergani–Çermik Fold Belt in southeastern Türkiye.

By integrating DEM-based terrain analysis, hydrological modelling, drainage orientation, valley cross-sections, river longitudinal profiles and statistical geomorphometry, the project aims to provide a quantitative assessment of regional fluvial landscape characteristics.

The complete workflow will be implemented in R, using openly accessible geospatial datasets and reproducible analytical procedures.

The study is designed to complement existing regional geomorphological research through a systematic and quantitative investigation of drainage-network organization and valley morphology.

---

## References and Data Sources

1. Karadoğan, S. (2009). Ergani-Çermik (Diyarbakır) Arasındaki Kenar Kıvrımları Kuşağı ve Çevresinin Jeomorfolojik Özellikleri. *Nature Sciences*, 4(4), 255–282. https://dergipark.org.tr/tr/pub/nwsanature/article/130561

2. Strahler, A. N. (1952). Hypsometric (area-altitude) analysis of erosional topography. *Geological Society of America Bulletin*, 63, 1117–1142.

3. Hack, J. T. (1973). Stream-profile analysis and stream-gradient index. *Journal of Research of the U.S. Geological Survey*, 1(4), 421–429.

4. NASA Earthdata. Shuttle Radar Topography Mission (SRTM). https://www.earthdata.nasa.gov/

5. HydroSHEDS. Hydrological data and maps. https://www.hydrosheds.org/

6. WhiteboxTools. Geospatial analysis platform. https://www.whiteboxgeo.com/

7. R Core Team. R: A Language and Environment for Statistical Computing. https://www.r-project.org/

---

**Prepared by Ahmet Solmaz**

*Geography | Geomorphology | Climatology | Hydroclimatic Research | GIS & Remote Sensing*
