# Fluvial Network Organization and Valley Morphometry across the Ergani–Çermik Fold Belt, Southeastern Türkiye

**Author:** Ahmet Solmaz  
**Study Area:** Ergani and Çermik, Diyarbakır, Türkiye  
**Research Domain:** Fluvial Geomorphology, Quantitative Geomorphometry, Terrain Analysis and Digital Elevation Modelling  
**Analytical Environment:** R / RStudio  
**DEM:** SRTM  
**Coordinate Reference System:** EPSG:32637

---

## Abstract

This study investigates the organization of the fluvial network and the morphometric characteristics of eight sub-basins across the Ergani–Çermik Fold Belt in southeastern Türkiye. The research area covers approximately 2,539.55 km² and comprises the districts of Ergani and Çermik. A digital elevation model (DEM) was used to characterize the topographic structure, drainage network, basin geometry, longitudinal channel profiles, and stream-gradient variations.

The terrain analysis indicates a mean elevation of 910.10 m, with elevations ranging from 524.88 to 1,710.30 m. The mean slope is 5.89°, although local slope values reach 46.64°. The eight delineated sub-basins collectively cover approximately 2,539.54 km² and contain a reported total channel length of 528.21 km.

Longitudinal profile analysis and the Stream Length–Gradient (SL) index reveal substantial variability among the sub-basins. The highest reported maximum SL values occur in SB-7 (2,853.62), SB-1 (2,522.18), and SB-3 (2,158.68). These variations indicate differences in channel-gradient characteristics and warrant further investigation in relation to topography, lithology, and structural controls.

Pearson and Spearman correlation analyses reveal strong associations among several morphometric variables. However, because the statistical sample consists of only eight sub-basins, these relationships are interpreted as exploratory rather than conclusive evidence.

The study provides a quantitative framework for examining drainage organization and basin-scale geomorphometric variability across the Ergani–Çermik region. The reliability of selected morphometric indices, particularly Form Factor, asymmetry factor, and transverse topographic symmetry factor, requires further methodological verification before final interpretation.

**Keywords:** Fluvial geomorphology; drainage network; basin morphometry; longitudinal profiles; Stream Length–Gradient index; DEM; Ergani; Çermik; southeastern Türkiye.

---

## 1. Introduction

Fluvial networks are important components of landscape organization and geomorphic evolution. Their spatial arrangement, channel gradients, drainage density, and basin geometry reflect the interaction of topography, lithology, structural controls, and surface processes.

Quantitative geomorphometric analysis provides a systematic approach to investigating these relationships. Digital elevation models allow the extraction of terrain attributes, drainage networks, watershed boundaries, and longitudinal channel profiles.

The Ergani–Çermik region is an appropriate geographical setting for examining spatial variations in drainage organization and basin morphology. Its topographic variability provides an opportunity to investigate differences in basin geometry and channel-gradient characteristics.

The principal objective of this research is to evaluate the morphometric organization of eight sub-basins and examine the spatial variability of their fluvial characteristics.

The specific objectives are:

1. To characterize the regional elevation and slope distribution.
2. To delineate and compare the eight sub-basins.
3. To quantify selected basin morphometric parameters.
4. To investigate longitudinal channel-profile characteristics.
5. To evaluate spatial variations in the Stream Length–Gradient index.
6. To examine statistical relationships among morphometric variables.
7. To identify methodological limitations and potential directions for further geomorphological investigation.

---

## 2. Study Area

The study area is located across the Ergani–Çermik region of Diyarbakır Province, southeastern Türkiye.

The total delineated area is approximately **2,539.55 km²**.

| District | Area (km²) | Perimeter (km) |
|---|---:|---:|
| Çermik | 941.62 | 150.56 |
| Ergani | 1,597.93 | 199.69 |
| **Total** | **2,539.55** | — |

Ergani represents approximately 62.9% of the study area, whereas Çermik accounts for approximately 37.1%.

The spatial distribution of elevation and slope provides the topographic context for interpreting the drainage network and basin morphometry.

**Figure 1.** Geographical location and boundaries of the Ergani–Çermik study area.  
**Figure 2.** Spatial distribution of elevation derived from the DEM.  
**Figure 3.** Slope distribution across the study area.

---

## 3. Data and Methods

### 3.1. Digital Elevation Model and Quality Assessment

The terrain analysis was based on an SRTM-derived digital elevation model. The DEM was processed using the Universal Transverse Mercator coordinate system, zone 37N (EPSG:32637).

The reported DEM resolution is approximately 59.7 m in both horizontal directions.

| Parameter | Value |
|---|---:|
| Coordinate Reference System | EPSG:32637 |
| X resolution | 59.7 m |
| Y resolution | 59.7 m |
| Minimum elevation | 524.88 m |
| Maximum elevation | 1,710.30 m |
| Mean elevation | 910.10 m |
| Standard deviation | 166.27 m |
| NoData cells | 621,442 |

The reported raster resolution and NoData distribution should be considered when interpreting local terrain and channel-gradient measurements. The large number of NoData cells requires an additional check of the raster extent and valid-data coverage.

### 3.2. Terrain Morphometry

The following terrain parameters were evaluated:

- Elevation
- Slope
- Aspect
- Topographic Position Index (TPI)
- Terrain Ruggedness Index (TRI)
- Local relief

These variables provide complementary information about regional topographic structure.

### 3.3. Drainage Network Extraction

The drainage network was extracted using a DEM-based hydrological workflow. Different flow-accumulation thresholds were evaluated to examine their influence on the estimated drainage network.

The reported threshold test is summarized below.

| Threshold (cells) | Estimated length (km) | Estimated drainage density (km/km²) |
|---:|---:|---:|
| 250 | 483.15 | 0.190 |
| 500 | 483.15 | 0.190 |
| 1,000 | 483.15 | 0.190 |
| 2,500 | 1,098.18 | 0.432 |
| 5,000 | 2,152.48 | 0.848 |

The threshold experiment demonstrates that the estimated drainage-network length is sensitive to the selected extraction threshold. The identical values for the first three thresholds should be checked against the underlying raster-processing workflow.

### 3.4. Basin Morphometry

Eight sub-basins were delineated and evaluated using selected morphometric parameters, including basin area, perimeter, total channel length, drainage density, stream frequency, drainage texture, relief, and selected shape or asymmetry indices.

The combined area of the eight sub-basins is 2,539.54 km², which is consistent with the reported study-area total within rounding differences.

### 3.5. Longitudinal Profile Analysis

Longitudinal profiles were evaluated to characterize elevation changes along the extracted stream channels.

The analysis included the number of observations, profile distance, minimum elevation, mean elevation, maximum elevation, mean slope, and maximum slope.

### 3.6. Stream Length–Gradient Index

The Stream Length–Gradient index was used to examine variations in channel-gradient characteristics.

The index is conventionally expressed as:

\[
SL = \left(\frac{\Delta H}{\Delta L}\right)L
\]

where:

- \(\Delta H\) represents the elevation difference along a channel segment;
- \(\Delta L\) represents the horizontal length of that segment;
- \(L\) represents the channel distance from the source to the midpoint of the segment.

The reported analysis uses a segment length of 500 m. Interpretation requires confirmation that segment distances and elevation differences were measured consistently along each individual channel.

### 3.7. Statistical Analysis

Pearson and Spearman correlation matrices were used to examine associations among basin morphometric variables.

Pearson correlation evaluates linear associations, whereas Spearman correlation evaluates monotonic relationships based on ranks.

Because only eight sub-basins were included, correlation results are treated as exploratory. Statistical significance testing, confidence intervals, and sensitivity analyses should accompany any stronger inferential claims.

---

## 4. Results

### 4.1. Regional Topographic Characteristics

The regional elevation ranges from 524.88 to 1,710.30 m, with a mean of 910.10 m and a standard deviation of 166.27 m.

The mean slope is 5.89°, while the maximum reported slope reaches 46.64°. This indicates that the regional terrain contains both relatively gentle surfaces and locally steep terrain.

| Variable | Minimum | Mean | Standard deviation | Maximum |
|---|---:|---:|---:|---:|
| Elevation (m) | 524.879 | 910.101 | 166.275 | 1,710.301 |
| Slope (°) | 0.000 | 5.892 | 6.014 | 46.641 |
| Aspect (°) | 0.000 | 178.896 | 105.127 | 360.000 |
| TPI | -13.782 | -0.003 | 1.566 | 20.260 |
| TRI | 0.000 | 4.953 | 5.098 | 49.841 |
| Local relief (m) | — | — | — | 435.799 |

The mean TPI value is close to zero, suggesting that positive and negative relative topographic positions balance at the regional scale. However, the substantial range indicates local topographic contrasts.

The TRI results also indicate spatial variability in terrain ruggedness. Local relief reaches 435.799 m, although the statistical distribution of this variable is not available in the supplied summary.

**Figure 4.** Topographic Position Index.  
**Figure 5.** Terrain Ruggedness Index.  
**Figure 6.** Local relief distribution.

### 4.2. Basin Morphometric Characteristics

The eight sub-basins display substantial variability in area, perimeter, channel length, drainage density, and relief.

| Basin | Area (km²) | Perimeter (km) | Channel length (km) | Drainage density | Stream frequency | Relief (m) |
|---|---:|---:|---:|---:|---:|---:|
| SB-1 | 209.17 | 58.82 | 53.49 | 0.2557 | 0.00478 | 1,101.45 |
| SB-2 | 350.97 | 81.11 | 72.56 | 0.2067 | 0.00285 | 710.06 |
| SB-3 | 554.81 | 96.29 | 37.66 | 0.0679 | 0.00180 | 600.89 |
| SB-4 | 194.13 | 77.41 | 3.81 | 0.0196 | 0.00515 | 374.70 |
| SB-5 | 38.46 | 30.60 | 9.55 | 0.2484 | 0.02600 | 1,052.95 |
| SB-6 | 252.10 | 83.09 | 93.70 | 0.3717 | 0.00397 | 1,061.65 |
| SB-7 | 467.69 | 92.53 | 162.78 | 0.3481 | 0.00214 | 741.52 |
| SB-8 | 472.21 | 90.13 | 94.66 | 0.2005 | 0.00212 | 752.55 |

SB-3 is the largest sub-basin by area, covering approximately 554.81 km². SB-5 is the smallest, with an area of 38.46 km².

SB-7 has the greatest reported total channel length (162.78 km), followed by SB-8 (94.66 km) and SB-6 (93.70 km).

The highest drainage density is reported for SB-6 (0.3717 km/km²), followed by SB-7 (0.3481 km/km²). SB-4 has the lowest value (0.0196 km/km²).

These contrasts indicate that basin area alone does not explain the spatial variation in drainage density. Differences in channel extraction, terrain characteristics, basin geometry, and potentially lithological conditions should be considered.

The particularly low channel length and drainage density reported for SB-4 require a quality-control check to determine whether the extracted network adequately represents its drainage structure.

**Figure 7.** Spatial distribution of the eight sub-basins.  
**Figure 8.** Basin area and perimeter comparison.  
**Figure 9.** Drainage density and stream frequency comparison.

### 4.3. Longitudinal Profile Characteristics

A total of 863 profile observations were reported across the eight sub-basins.

| Basin | Observations | Maximum distance (km) | Minimum elevation (m) | Mean elevation (m) | Maximum elevation (m) | Mean slope (°) | Maximum slope (°) |
|---|---:|---:|---:|---:|---:|---:|---:|
| SB-1 | 81 | 6.058 | 799.12 | 879.12 | 1,142.84 | 11.53 | 31.47 |
| SB-2 | 114 | 8.563 | 804.58 | 1,255.24 | — | 8.39 | 29.75 |
| SB-3 | 60 | 5.078 | 781.02 | 889.17 | 1,178.32 | 3.90 | 22.31 |
| SB-4 | 31 | 0.076 | 763.54 | 764.34 | 765.16 | 1.08 | 1.44 |
| SB-5 | 18 | 3.595 | 950.55 | 1,032.85 | 1,185.25 | 7.16 | 21.96 |
| SB-6 | 158 | 13.569 | 699.81 | 903.36 | 1,417.10 | 12.13 | 34.82 |
| SB-7 | 276 | 14.579 | 794.03 | 900.72 | 1,310.77 | 5.25 | 25.75 |
| SB-8 | 153 | 14.579 | 795.23 | 997.70 | 1,367.52 | 6.23 | 32.66 |

SB-6 exhibits the highest mean slope (12.13°), followed by SB-1 (11.53°). SB-4 has a very low mean slope (1.08°), but its reported maximum profile distance is only 0.076 km. This unusually short profile should be investigated before making direct comparisons with the other sub-basins.

SB-7 has the greatest number of profile observations (276), while SB-5 has the fewest (18). The variation in observation numbers may reflect differences in channel length, sampling procedures, or extracted profile geometry.

The profiles provide a basis for identifying channel-gradient variations. Nevertheless, interpretation of knickpoints or anomalous profile segments requires inspection of the actual longitudinal profile plots and the underlying elevation samples.

**Figure 10–17.** Longitudinal channel profiles for SB-1 to SB-8.

### 4.4. Stream Length–Gradient Index

The SL analysis includes 133 channel segments with a nominal segment length of 500 m.

| Basin | Segments | Minimum SL | Mean SL | Median SL | Maximum SL | Mean elevation difference (m) |
|---|---:|---:|---:|---:|---:|---:|
| SB-1 | 21 | 149.35 | 927.55 | 880.47 | 2,522.18 | 194.48 |
| SB-2 | 17 | 234.03 | 1,308.45 | 813.66 | 3,336.40 | 184.63 |
| SB-3 | 10 | 83.45 | 672.22 | 431.93 | 2,158.68 | 181.28 |
| SB-4 | 2 | 1.53 | 1.58 | 1.58 | 1.62 | 1.19 |
| SB-5 | 7 | 50.41 | 310.68 | 365.38 | 501.66 | 76.49 |
| SB-6 | 27 | 76.11 | 687.51 | 532.07 | 2,030.81 | 102.12 |
| SB-7 | 29 | 205.63 | 1,160.23 | 1,121.65 | 2,853.62 | 130.65 |
| SB-8 | 20 | 25.08 | 583.52 | 422.30 | 1,452.35 | 57.04 |

The highest maximum SL value occurs in SB-7 (2,853.62), followed by SB-2 (3,336.40) and SB-1 (2,522.18). Accordingly, SB-2 actually has the highest reported maximum SL value among the eight basins.

The mean SL values are highest in SB-2 (1,308.45) and SB-7 (1,160.23). These values indicate substantial spatial differences in channel-gradient characteristics.

However, SB-4 contains only two segments, making its summary statistics unsuitable for robust comparison with the other basins. The SL index is also sensitive to DEM resolution, channel extraction, segment length, and local lithological contrasts.

High SL values should therefore be interpreted as locations requiring further geomorphological investigation rather than as direct evidence of active tectonic deformation.

**Figure 18.** Spatial distribution of SL index values.  
**Figure 19.** Comparison of SL index distributions among sub-basins.

### 4.5. Pearson Correlation Analysis

Pearson correlation analysis reveals several strong relationships among the selected morphometric variables.

The strongest positive association is observed between stream frequency and drainage texture (r = 0.9821). A strong negative relationship occurs between perimeter and drainage texture (r = -0.9593).

Relief is positively associated with AF (r = 0.8875). Drainage density also exhibits a positive association with relief (r = 0.7649).

These relationships indicate that basin geometry, drainage-network characteristics, and relief are not statistically independent within the eight-basin sample.

The correlations should be interpreted cautiously because several variables may share mathematical components or be affected by basin size.

### 4.6. Spearman Correlation Analysis

Spearman correlation produces particularly strong rank-based associations.

Area and stream frequency show a perfect negative rank correlation (ρ = -1.0000), while perimeter and drainage texture also exhibit a perfect negative rank correlation (ρ = -1.0000).

These perfect relationships should not be interpreted as definitive regional laws. With only eight observations, rank correlations can become extreme, especially when variables have strongly ordered or mathematically related values.

A larger sample of sub-basins and additional statistical tests would be necessary to establish whether these relationships are robust.

**Figure 20.** Pearson correlation matrix of basin morphometric variables.  
**Figure 21.** Spearman correlation matrix of basin morphometric variables.

---

## 5. Discussion

The results demonstrate considerable morphometric variability across the eight sub-basins of the Ergani–Çermik region.

The contrast between SB-3, the largest basin, and SB-5, the smallest basin, illustrates the range of basin geometries represented in the study area. The differences in drainage density further indicate that basin size alone cannot account for the observed organization of the extracted drainage network.

The longitudinal profile results reveal differences in channel-gradient characteristics. SB-6 and SB-1 exhibit relatively high mean profile slopes, whereas SB-4 has a very low mean slope and an unusually short reported profile. These findings suggest that the extracted channel profiles should be evaluated individually rather than treated as equivalent observations.

The SL results identify several segments with comparatively high index values, particularly in SB-2, SB-7, and SB-1. Such locations may reflect local changes in channel gradient associated with topographic, lithological, or structural controls. Distinguishing among these explanations requires geological information and spatial examination of the corresponding channel segments.

The correlation results reveal strong associations among morphometric variables, but the small sample size limits statistical inference. The relationships are best understood as preliminary patterns that can guide more detailed investigation.

The analysis also identifies methodological issues that should be resolved before the results are used to support strong tectonic or structural interpretations. In particular, the Form Factor calculation must be revised, the AF and T-factor procedures must be validated, and the drainage-network hierarchy must be checked.

---

## 6. Methodological Limitations

Several limitations should be acknowledged.

1. The DEM has a reported resolution of approximately 59.7 m. Small channels and narrow valley features may therefore be incompletely represented.
2. The number of valid DEM cells and the spatial distribution of NoData cells require further verification.
3. The Form Factor values are constant across all basins and cannot be used for meaningful basin comparisons in their current form.
4. Stream Number equals one for all basins, preventing the calculation of a meaningful bifurcation ratio.
5. The AF and T-factor calculations require validation against standard geomorphometric definitions.
6. The circular orientation statistic has a very low concentration value (ρ = 0.0416), indicating no clear directional concentration in the reported result.
7. Correlation analyses are based on only eight sub-basins and should be treated as exploratory.
8. SB-4 has very few SL segments and an unusually short longitudinal profile, limiting direct comparison with other basins.
9. Geological and lithological datasets are needed before attributing channel anomalies to tectonic controls.

---

## 7. Scientific Contribution

This study establishes a quantitative geomorphometric framework for examining fluvial-network organization across the Ergani–Çermik region.

Its main contribution is the integration of terrain characteristics, basin morphometry, longitudinal profiles, and channel-gradient indices within a reproducible R-based workflow.

The results provide a preliminary basis for identifying spatial contrasts among sub-basins and selecting locations for more detailed geomorphological investigation.

The research also demonstrates the importance of methodological validation when applying automated DEM-based geomorphometric techniques to structurally complex landscapes.

---

## 8. Conclusion

The study area covers approximately 2,539.55 km² and exhibits a broad elevation range from 524.88 to 1,710.30 m. The eight delineated sub-basins show substantial differences in area, drainage density, channel length, relief, and longitudinal profile characteristics.

SB-3 is the largest basin, while SB-5 is the smallest. SB-7 has the greatest reported total channel length, and SB-6 has the highest reported drainage density.

The SL analysis identifies high maximum values in SB-2, SB-7, and SB-1, indicating notable spatial variability in channel-gradient characteristics. These results provide a useful basis for further investigation but do not independently establish tectonic activity.

Pearson and Spearman analyses reveal strong associations among several morphometric variables. Nevertheless, the limited number of sub-basins and the mathematical relationships among some variables require cautious interpretation.

Overall, the study provides a preliminary quantitative assessment of fluvial-network organization and basin morphometry in the Ergani–Çermik region. Further validation of selected indices and integration of geological information will be essential for developing stronger geomorphological interpretations.

---

## 9. Reproducibility and Repository Structure

The analysis is implemented in R/RStudio. The repository contains the analytical code, processed results, and graphical outputs.

The workflow is intended to support reproducibility and further methodological development in quantitative fluvial geomorphology.

**Author:** Ahmet Solmaz  
**Repository:** [GitHub project repository](https://github.com/ahmetsolmaz2134/Fluvial-Network-Organization-and-Valley-Morphometry-across-the-Ergani-ermik-Fold-Belt-T-rkiye)

---

*Note: Figure references, numerical tables, and methodological descriptions should be checked against the final exported figures, workbook, and R code before publication or academic submission.*
