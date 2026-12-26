# Fluvial Network Organization and Valley Morphometry across the Ergani–Çermik Fold Belt, Southeastern Türkiye

**Author:** Ahmet Solmaz  
**Study Area:** Ergani and Çermik, Diyarbakır, Southeastern Türkiye  
**Research Fields:** Fluvial Geomorphology, Quantitative Geomorphometry, Terrain Analysis, Hydrological Modelling and Digital Elevation Modelling  
**Analytical Environment:** R / RStudio  
**Digital Elevation Model:** SRTM-derived DEM  
**Coordinate Reference System:** EPSG:32637

---

# Abstract

This study examines the spatial organization of the fluvial network and the morphometric characteristics of eight sub-basins across the Ergani–Çermik region of southeastern Türkiye. The research area covers approximately 2,539.55 km² and includes the districts of Ergani and Çermik in Diyarbakır Province.

A DEM-based geomorphometric framework was implemented in R to investigate regional elevation, slope, aspect, terrain position, surface ruggedness, local relief, hydrological connectivity, basin geometry, longitudinal channel profiles, and stream-gradient characteristics. The workflow also incorporates Pearson correlation, principal component analysis (PCA), and hierarchical clustering to explore relationships among selected basin morphometric variables.

The DEM indicates a mean elevation of 910.10 m, ranging from 524.88 to 1,710.30 m. The mean terrain slope is 5.89°, while the maximum recorded slope reaches 46.64°. The eight delineated sub-basins cover approximately 2,539.54 km² and contain a reported cumulative channel length of 528.21 km.

Substantial spatial variability is observed in drainage density, channel length, basin relief, and longitudinal channel characteristics. SB-7 exhibits the greatest reported total channel length (162.78 km), whereas SB-6 has the highest drainage density (0.3717 km/km²). The Stream Length–Gradient index also reveals marked differences among sub-basins, with maximum values reaching 3,336.40 in SB-2 and 2,853.62 in SB-7.

The statistical analyses indicate strong associations among selected morphometric variables. However, the limited number of sub-basins (n = 8), potential mathematical dependencies among variables, and methodological uncertainties in selected indices require cautious interpretation.

The study provides a reproducible R-based framework for evaluating fluvial-network organization and basin-scale geomorphometric variability in a structurally complex landscape.

**Keywords:** Fluvial geomorphology; drainage network; basin morphometry; longitudinal profiles; Stream Length–Gradient index; terrain analysis; PCA; hierarchical clustering; Ergani; Çermik; southeastern Türkiye.

---

# 1. Introduction

Fluvial drainage networks are fundamental components of landscape evolution. Their spatial organization reflects the combined influence of topography, geological structure, lithological resistance, surface runoff, and erosional processes.

Quantitative geomorphometry provides a framework for measuring these relationships through terrain attributes, drainage-network characteristics, watershed geometry, and channel-profile analysis.

Digital elevation models have substantially improved the ability to extract hydrological and geomorphological information over extensive geographical areas. In particular, DEM-based methods enable the derivation of elevation, slope, aspect, topographic position, terrain ruggedness, flow direction, flow accumulation, and drainage networks within a consistent analytical environment.

The Ergani–Çermik region offers an opportunity to investigate spatial variability in fluvial organization across a landscape characterized by substantial topographic differences.

The main objective of this research is to evaluate the organization of the fluvial network and the morphometric characteristics of eight sub-basins.

The specific objectives are:

1. To characterize the regional topographic structure using DEM-derived terrain parameters.
2. To examine the spatial distribution of elevation, slope, aspect, TPI, TRI, and local relief.
3. To investigate the influence of flow-accumulation thresholds on drainage-network extraction.
4. To quantify the morphometric characteristics of eight sub-basins.
5. To compare longitudinal channel profiles and channel-gradient characteristics.
6. To evaluate the spatial distribution of the Stream Length–Gradient index.
7. To investigate statistical relationships among basin morphometric parameters.
8. To explore the multivariate structure of basin characteristics through PCA and hierarchical clustering.

# 2. Study Area

The research area is located in the Ergani–Çermik region of Diyarbakır Province, southeastern Türkiye.

The total study area is approximately 2,539.55 km².

| District | Area (km²) | Perimeter (km) | Percentage of study area |
|---|---:|---:|---:|
| Çermik | 941.62 | 150.56 | 37.1% |
| Ergani | 1,597.93 | 199.69 | 62.9% |
| **Total** | **2,539.55** | — | **100%** |

Ergani constitutes approximately 62.9% of the total research area, while Çermik represents approximately 37.1%.

## 2.1. Study Area Location

![Figure 1. Geographical location of the Ergani–Çermik study area](Fig01_Study_Area_Location_Map.png)

**Figure 1. Study area location map.**

The geographical distribution of the study area provides the spatial framework for the subsequent terrain and drainage analyses. The two districts form the regional boundary within which the eight sub-basins were investigated.

# 3. Data and Methodology

## 3.1. Digital Elevation Model

The geomorphometric analysis was based on a Shuttle Radar Topography Mission (SRTM)-derived digital elevation model.

The DEM was processed in a projected coordinate system (EPSG:32637), allowing terrain and hydrological calculations to be performed using metric units.

### DEM quality-control summary

| Parameter | Value |
|---|---:|
| CRS | EPSG:32637 |
| X resolution | 59.7 m |
| Y resolution | 59.7 m |
| Minimum elevation | 524.88 m |
| Maximum elevation | 1,710.30 m |
| Mean elevation | 910.10 m |
| Standard deviation | 166.27 m |
| NoData cells | 621,442 |

The reported DEM resolution is approximately 59.7 m. Consequently, the representation of narrow valleys, small tributaries, and localized channel-gradient changes may be limited by raster resolution.

The NoData distribution should also be considered when interpreting terrain and drainage outputs.

## 3.2. Terrain Analysis

The following terrain parameters were derived:

- Elevation
- Slope
- Aspect
- Hillshade
- Topographic Position Index (TPI)
- Terrain Ruggedness Index (TRI)
- Local relief
- Curvature

These parameters provide complementary information about the regional topographic structure and local terrain variability.

## 3.3. Hydrological Analysis

The hydrological workflow incorporated:

- D8 flow direction
- Flow accumulation
- Drainage-network extraction
- Strahler stream ordering
- Drainage-density estimation
- Stream orientation analysis
- Sub-basin delineation

Different flow-accumulation thresholds were evaluated to examine the sensitivity of the extracted drainage network to threshold selection.

## 3.4. Basin Morphometry

Eight sub-basins were analyzed using selected morphometric variables:

- Basin area
- Basin perimeter
- Total channel length
- Drainage density
- Stream frequency
- Drainage texture
- Basin relief
- Asymmetry Factor (AF)
- Transverse Topographic Symmetry Factor (T)

The Form Factor, AF, and T-factor calculations require methodological validation before their values can be used for definitive geomorphological interpretation.

## 3.5. Longitudinal Profile Analysis

Longitudinal channel profiles were used to investigate elevation changes along the extracted streams.

The analysis included profile length, minimum elevation, mean elevation, maximum elevation, mean slope, and maximum slope.

## 3.6. Stream Length–Gradient Index

The Stream Length–Gradient index was used to examine spatial changes in channel-gradient characteristics.

\[
SL = \left(\frac{\Delta H}{\Delta L}\right)L
\]

where:

- \(\Delta H\) is the elevation difference along a channel segment;
- \(\Delta L\) is the segment length;
- \(L\) is the channel distance from the source to the midpoint of the segment.

The reported segment length is 500 m. Comparisons require consistent distance measurement along individual channel geometries.

## 3.7. Statistical and Multivariate Analysis

Pearson and Spearman correlation analyses were used to investigate relationships among morphometric variables.

Principal Component Analysis (PCA) was included to explore the multivariate structure of the basin dataset, while hierarchical clustering was used to examine similarities among the eight sub-basins.

Because the sample consists of only eight sub-basins, multivariate results should be treated as exploratory.

# 4. Results

## 4.1. Regional Elevation Distribution

![Figure 2. Digital elevation model of the study area](Fig02_Elevation_Map.png)

**Figure 2. Elevation distribution across the Ergani–Çermik region.**

The elevation map provides the fundamental topographic representation of the research area.

The DEM indicates an elevation range from 524.88 to 1,710.30 m, with a mean elevation of 910.10 m and a standard deviation of 166.27 m.

The total elevation range is approximately 1,185.42 m. This vertical variation indicates considerable topographic differentiation within the study area.

Such differences are relevant to the interpretation of drainage-network organization because elevation gradients influence surface-water routing and channel-profile characteristics.

The elevation distribution should be evaluated together with slope, local relief, and channel profiles rather than interpreted independently.

## 4.2. Slope Distribution

![Figure 3. Slope map of the study area](Fig03_Slope_Map.png)

**Figure 3. Spatial distribution of terrain slope.**

The mean slope is 5.89°, with a standard deviation of 6.01°. The maximum slope reaches 46.64°.

The difference between mean and maximum slope indicates that the study area includes both relatively gentle terrain and localized steep surfaces.

Steep terrain may be associated with valley margins, dissected slopes, and topographic transitions. However, the spatial relationship between slope and geological structure cannot be established from slope values alone.

The slope map provides an important reference for interpreting local relief and longitudinal channel gradients.

## 4.3. Aspect Distribution

![Figure 4. Terrain aspect map](Fig04_Aspect_Map.png)

**Figure 4. Terrain aspect distribution.**

The mean aspect is 178.90°. However, aspect is a circular variable, and its arithmetic mean must be interpreted carefully.

Aspect values represent the orientation of slope surfaces and can contribute to understanding the spatial arrangement of hillslopes.

A regional mean aspect does not necessarily indicate a single dominant slope orientation. The complete circular distribution and the spatial arrangement of aspect classes should be considered.

## 4.4. Hillshade and Terrain Structure

![Figure 5. Hillshade representation of the study area](Fig05_Hillshade_Map.png)

**Figure 5. Hillshade map.**

The hillshade representation emphasizes the spatial organization of ridges, valleys, and topographic transitions.

It is particularly useful for visualizing the relationship between terrain morphology and the extracted drainage network.

Hillshade is a visualization product rather than an independent measurement of tectonic activity. Its interpretation should be supported by elevation, slope, curvature, and geological information.

## 4.5. Topographic Position Index

![Figure 6. Topographic Position Index map](Fig06_TPI_Map.png)

**Figure 6. Topographic Position Index distribution.**

The TPI values range from -13.782 to 20.260, with a mean of -0.003 and a standard deviation of 1.566.

The mean value is close to zero, indicating that positive and negative relative topographic positions approximately balance at the regional scale.

Negative TPI values generally represent locations lower than their surrounding terrain, whereas positive values represent relatively elevated positions.

The broad range of TPI values indicates the presence of contrasting local topographic positions. These contrasts are important for examining the relationship between valley floors, slopes, and surrounding ridges.

## 4.6. Terrain Ruggedness Index

![Figure 7. Terrain Ruggedness Index map](Fig07_TRI_Map.png)

**Figure 7. Terrain Ruggedness Index distribution.**

The TRI has a reported mean of 4.953, standard deviation of 5.098, minimum of 0, and maximum of 49.841.

The variation in TRI indicates that terrain ruggedness is not spatially uniform.

Higher TRI values identify locations with greater local elevation variability, while lower values represent comparatively smoother terrain.

The interpretation of TRI depends on the calculation method and neighbourhood scale. Therefore, the values should be considered in relation to the raster resolution and the moving-window configuration used in the analysis.

## 4.7. Local Relief

![Figure 8. Local relief map](Fig08_Local_Relief_Map.png)

**Figure 8. Local relief distribution.**

The maximum reported local relief is 435.799 m.

Local relief provides information about elevation differences within a defined neighbourhood and is useful for identifying areas characterized by strong topographic dissection.

The reported maximum suggests that substantial local elevation contrasts occur within at least part of the study area.

Because the minimum, mean, and standard deviation were not supplied in the summary, the spatial distribution should be interpreted primarily through the map rather than through an incomplete statistical description.

## 4.8. Curvature

![Figure 9. Terrain curvature map](Fig09_Curvature_Map.png)

**Figure 9. Terrain curvature distribution.**

Curvature describes the geometric form of the land surface and can be used to distinguish convex, concave, and relatively planar terrain configurations.

Convex and concave terrain forms may influence local runoff convergence and hillslope processes.

The curvature map complements the TPI and TRI results by providing information about terrain shape. However, curvature is sensitive to DEM resolution and surface noise, and should not be interpreted as a direct indicator of erosion rates.

# 5. Hydrological and Drainage-Network Results

## 5.1. D8 Flow Direction

![Figure 10. D8 flow direction map](Fig10_Flow_Direction_D8.png)

**Figure 10. D8 flow direction.**

The D8 algorithm assigns flow from each raster cell towards one of its eight neighbouring cells according to the steepest downslope direction.

This procedure provides the basis for deriving flow accumulation and the drainage network.

The resulting flow-direction map represents the modelled routing of surface water across the DEM. Its reliability depends on DEM quality, sink treatment, and the hydrological conditioning procedure.

## 5.2. Flow Accumulation

![Figure 11. Logarithmic flow accumulation map](Fig11_Flow_Accumulation_Log10.png)

**Figure 11. Log-transformed flow accumulation.**

Flow accumulation represents the number of upstream raster cells contributing to each cell.

The logarithmic representation makes it easier to visualize differences between low-accumulation hillslope areas and concentrated drainage pathways.

High-accumulation cells generally correspond to locations where the modelled surface-flow network converges.

The map is useful for identifying potential channel corridors, although field observations and independent hydrographic data are needed for validation.

## 5.3. Strahler Drainage Network

![Figure 12. Strahler stream-order drainage network](Fig12_Strahler_Drainage_Network.png)

**Figure 12. Strahler stream-order drainage network.**

The Strahler ordering system classifies channels according to their network hierarchy.

First-order channels represent the smallest mapped tributaries. When two channels of the same order join, the downstream channel receives the next order.

This classification provides a framework for evaluating drainage-network hierarchy and structural organization.

The supplied basin summary reports a Stream Number of one for every basin and missing Mean Rb values. Therefore, the stream-order hierarchy and the underlying stream-count calculations must be checked before deriving reliable bifurcation ratios.

## 5.4. Stream Orientation

![Figure 13. Stream orientation rose diagram](Fig13_Stream_Orientation_Rose_Diagram.png)

**Figure 13. Circular distribution of stream orientations.**

The reported mean azimuth is -142.6°, while the circular concentration statistic is 0.0416.

The very low concentration value indicates that the reported stream orientations do not form a strongly concentrated directional distribution.

Consequently, the mean azimuth should not be interpreted as evidence of a dominant regional drainage orientation.

The calculation should also be reviewed to ensure that individual stream geometries were handled separately and that artificial segments were not generated between disconnected stream features.

# 6. Sub-Basin Morphometry and Valley-Related Analysis

## 6.1. Sub-Basin Distribution

![Figure 14. Spatial distribution of selected sub-basins](Fig14_Selected_Subbasins_Map.png)

**Figure 14. Delineated sub-basins across the study area.**

Eight sub-basins were delineated, with a combined area of approximately 2,539.54 km².

Their spatial distribution provides the basis for comparing drainage characteristics and topographic variability.

The sub-basins differ substantially in size, channel length, drainage density, and relief. These differences indicate that the regional drainage system cannot be characterized by a single representative basin geometry.

## 6.2. Valley Slope Comparison

![Figure 15. Valley slope comparison among sub-basins](Fig15_Valley_Slope_Comparison.png)

**Figure 15. Comparison of slope characteristics among selected sub-basins.**

The valley-slope comparison provides an indication of differences in terrain steepness among the selected basin environments.

The supplied summary indicates that SB-6 has the highest mean longitudinal-profile slope (12.13°), followed by SB-1 (11.53°). SB-4 has a mean slope of 1.08%, as reported in degrees in the profile summary, and a maximum slope of 1.44°.

These differences may reflect contrasting channel and valley settings. Nevertheless, slope comparisons alone do not quantify valley-floor width, valley depth, or cross-sectional asymmetry.

The present analysis should therefore be described as a valley-slope and channel-profile comparison rather than a complete quantitative valley-cross-section analysis.

## 6.3. Asymmetry Factor

![Figure 16. Asymmetry Factor across sub-basins](Fig16_Asymmetry_Factor_AF.png)

**Figure 16. Reported Asymmetry Factor values.**

The reported AF values range from 0.72 in SB-7 to 76.51 in SB-5.

In conventional basin morphometry, the Asymmetry Factor is calculated from the relative area of one side of a basin with respect to the total basin area:

\[
AF = 100\left(\frac{A_r}{A_t}\right)
\]

where:

- \(A_r\) is the area of the selected basin side;
- \(A_t\) is the total basin area.

Values near 50 generally indicate approximate symmetry under the selected reference orientation, whereas larger departures may indicate basin asymmetry.

However, the AF values in this project require verification because the current calculation approach uses a geometric division based on the basin bounding box rather than a validated basin reference axis and downstream flow direction.

Accordingly, the mapped values are presented as preliminary computational outputs and should not be used as conclusive evidence of tectonic tilting.

## 6.4. Longitudinal River Profiles

![Figure 17. Longitudinal river profiles](Fig17_Longitudinal_River_Profiles.png)

**Figure 17. Longitudinal profiles of the eight sub-basins.**

A total of 863 profile observations were reported across the eight sub-basins.

| Basin | Observations | Maximum distance (km) | Minimum elevation (m) | Mean elevation (m) | Maximum elevation (m) | Mean slope (°) | Maximum slope (°) |
|---|---:|---:|---:|---:|---:|---:|---:|
| SB-1 | 81 | 6.058 | 799.126 | 879.126 | 1,142.84 | 11.535 | 31.472 |
| SB-2 | 114 | 8.563 | 804.587 | 1,255.245 | — | 8.390 | 29.756 |
| SB-3 | 60 | 5.078 | 781.028 | 889.178 | 1,178.327 | 3.905 | 22.313 |
| SB-4 | 31 | 0.076 | 763.544 | 764.340 | 765.166 | 1.081 | 1.442 |
| SB-5 | 18 | 3.595 | 950.556 | 1,032.850 | 1,185.255 | 7.168 | 21.969 |
| SB-6 | 158 | 13.569 | 699.813 | 903.367 | 1,417.108 | 12.136 | 34.823 |
| SB-7 | 276 | 14.579 | 794.036 | 900.728 | 1,310.771 | 5.251 | 25.755 |
| SB-8 | 153 | 14.579 | 795.234 | 997.707 | 1,367.527 | 6.233 | 32.660 |

SB-6 exhibits the highest mean profile slope (12.136°), followed by SB-1 (11.535°).

SB-7 has the largest number of profile observations (276), whereas SB-5 has the fewest (18).

The reported profile distance is greatest in SB-7 and SB-8, at 14.579 km. SB-6 follows with 13.569 km.

SB-4 is a notable exception: its reported maximum profile distance is only 0.076 km. This value is substantially smaller than those of the other sub-basins and requires verification of profile geometry and distance calculation.

The profile statistics indicate substantial variation in channel-gradient characteristics. However, the identification of knickpoints requires examination of the actual elevation-distance curves and should not be inferred from maximum slope alone.

## 6.5. Stream Length–Gradient Index

![Figure 18. Stream Length–Gradient index profiles](Fig18_SL_Index_Profiles.png)

**Figure 18. Stream Length–Gradient index profiles.**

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

SB-2 has the highest maximum SL value (3,336.40), followed by SB-7 (2,853.62) and SB-1 (2,522.18).

The highest mean SL value is also recorded in SB-2 (1,308.45), followed by SB-7 (1,160.23).

These results demonstrate considerable variation in the reported channel-gradient index among the sub-basins.

High SL values may be associated with local channel-gradient changes, lithological contrasts, structural controls, or variations in the geomorphic history of the landscape.

Nevertheless, SL anomalies do not independently demonstrate active tectonic deformation. Geological mapping, lithological information, field validation, and comparison with regional structural data are necessary for stronger interpretations.

SB-4 contains only two segments, limiting the reliability of its SL summary statistics. Its values should not be compared directly with basins containing substantially more segments.

# 7. Statistical and Multivariate Results

## 7.1. Pearson Correlation Matrix

![Figure 19. Pearson correlation matrix](Fig19_Correlation_Matrix_Pearson.png)

**Figure 19. Pearson correlation matrix of basin morphometric variables.**

The Pearson correlation matrix identifies several strong linear associations among the selected morphometric parameters.

The strongest positive relationship is observed between Stream Frequency and Drainage Texture (r = 0.9821).

Other notable relationships include:

| Variable pair | Pearson r | Interpretation |
|---|---:|---|
| Stream Frequency – Drainage Texture | 0.9821 | Very strong positive association |
| Relief – AF | 0.8875 | Strong positive association |
| Drainage Density – Relief | 0.7649 | Strong positive association |
| Perimeter – Drainage Texture | -0.9593 | Very strong negative association |
| Perimeter – Stream Frequency | -0.9050 | Very strong negative association |
| Area – Drainage Texture | -0.7800 | Strong negative association |
| Area – Stream Frequency | -0.7539 | Strong negative association |

The results suggest that basin geometry and drainage-network variables are strongly interrelated within the sample.

However, some morphometric variables may share mathematical components or be influenced by basin area. Therefore, strong correlations do not necessarily represent independent geomorphological processes.

The sample size is limited to eight sub-basins. These correlations should consequently be treated as exploratory relationships rather than definitive regional statistical laws.

## 7.2. Spearman Rank Correlation

The Spearman matrix is available in the results workbook and provides a complementary rank-based evaluation.

The strongest reported relationships include:

- Area and Stream Frequency: ρ = -1.0000.
- Perimeter and Drainage Texture: ρ = -1.0000.
- Area and Perimeter: ρ = 0.9286.
- Drainage Density and Relief: ρ = 0.7619.
- Relief and AF: ρ = 0.6905.

The perfect negative rank correlations require cautious interpretation because the sample includes only eight observations.

Spearman correlation identifies monotonic associations but does not establish causal relationships or demonstrate tectonic control.

## 7.3. Principal Component Analysis

![Figure 20. Principal Component Analysis biplot](Fig20_PCA_Biplot.png)

**Figure 20. PCA biplot of basin morphometric characteristics.**

PCA is intended to summarize multivariate relationships among morphometric variables and identify dominant dimensions of variation.

The biplot can be used to evaluate:

- Similarity among basin observations;
- Relationships among variable vectors;
- Potentially dominant morphometric gradients;
- Contrasts between basin geometry and drainage characteristics.

The interpretation of the PCA biplot requires the explained variance of the principal components, variable loadings, and the scaling procedure used before PCA.

Because only eight basins are included, the PCA should be regarded as exploratory. The current figure should not be used to claim a statistically stable regional classification without further validation.

## 7.4. Hierarchical Clustering

![Figure 21. Hierarchical clustering dendrogram](Fig21_Hierarchical_Clustering_Dendrogram.png)

**Figure 21. Hierarchical clustering of the eight sub-basins.**

Hierarchical clustering provides an exploratory classification of sub-basins based on similarities among selected morphometric variables.

The dendrogram illustrates the relative dissimilarity among basin observations under the selected distance metric and linkage method.

The resulting groups may help identify basins with comparable morphometric characteristics.

However, the cluster structure is sensitive to variable scaling, distance definition, linkage method, and the small number of observations.

The clustering results should therefore be interpreted as a preliminary grouping rather than a definitive geomorphological regionalization.

# 8. Integrated Geomorphological Discussion

The results reveal considerable spatial variability in terrain and drainage characteristics across the Ergani–Çermik region.

The elevation range of approximately 1,185 m and the presence of locally steep terrain provide an important topographic context for the observed differences among sub-basins.

The contrast between SB-3, the largest basin (approximately 554.82 km²), and SB-5, the smallest basin (approximately 38.46 km²), illustrates the broad range of basin geometry represented in the study area.

SB-7 has the greatest reported total channel length (162.78 km), while SB-6 has the highest drainage density (0.3717 km/km²). This indicates that basin size and drainage-network characteristics do not vary in a simple proportional manner.

Longitudinal profiles reveal substantial differences in mean channel slope. SB-6 and SB-1 have comparatively high mean profile slopes, whereas SB-4 has an unusually short reported profile and requires additional quality control.

The SL analysis identifies particularly high values in SB-2 and SB-7. These locations provide potential targets for further geomorphological investigation. However, the index alone cannot distinguish between lithological, topographic, and tectonic explanations.

The statistical results reveal strong relationships among several morphometric variables. Nevertheless, the small sample size and potential mathematical dependencies among parameters limit the strength of inferential conclusions.

Overall, the results support the existence of substantial morphometric variability among the eight sub-basins. More detailed geological and field-based evidence is necessary to determine the processes responsible for this variability.

# 9. Methodological Limitations and Quality Control

The following limitations should be considered when interpreting the results:

1. The DEM resolution is approximately 59.7 m, potentially limiting the representation of small tributaries and narrow valley forms.
2. The NoData distribution requires additional spatial quality control.
3. The reported Form Factor is constant (0.64) across all basins because the formula used in the current workflow reduces algebraically to a constant. It must be recalculated using the conventional basin-length definition.
4. Stream Number is reported as one for every basin, and Mean Rb is missing. The stream-order counts and bifurcation-ratio calculations require verification.
5. AF and T-factor calculations require validation against their standard geomorphometric definitions.
6. The stream-orientation concentration value is very low (0.0416), and the azimuth calculation should be checked for geometry-part handling.
7. The correlation and multivariate analyses are based on eight sub-basins and should be considered exploratory.
8. SB-4 has an unusually short reported longitudinal profile and only two SL segments.
9. The current valley-slope analysis does not independently provide quantitative valley-floor width, relative valley depth, or cross-sectional asymmetry.
10. Geological and lithological datasets are needed before attributing channel anomalies to tectonic processes.

# 10. Scientific Contribution

This research provides a reproducible R-based framework for investigating fluvial-network organization and basin-scale geomorphometric variability in the Ergani–Çermik region.

The principal contribution is the integration of:

- DEM-derived terrain analysis;
- Hydrological modelling and drainage-network extraction;
- Sub-basin morphometric comparison;
- Longitudinal channel-profile analysis;
- Stream Length–Gradient index evaluation;
- Pearson correlation;
- Principal Component Analysis;
- Hierarchical clustering.

The integrated workflow provides a basis for identifying morphometric contrasts among sub-basins and selecting locations for further geomorphological investigation.

The study also highlights the importance of methodological validation when automated geomorphometric indices are applied to structurally complex landscapes.

# 11. Conclusion

The Ergani–Çermik study area covers approximately 2,539.55 km² and exhibits substantial topographic variation, with elevations ranging from 524.88 to 1,710.30 m.

The eight sub-basins demonstrate considerable differences in basin area, drainage density, total channel length, relief, and longitudinal profile characteristics.

SB-3 is the largest basin, whereas SB-5 is the smallest. SB-7 has the greatest reported total channel length, and SB-6 has the highest drainage density.

The SL analysis identifies high maximum values in SB-2 (3,336.40), SB-7 (2,853.62), and SB-1 (2,522.18). These results indicate spatial variability in channel-gradient characteristics and provide a basis for further investigation.

Pearson and Spearman correlation analyses reveal strong associations among selected morphometric parameters. Nevertheless, the limited sample size and potential mathematical dependencies among variables require cautious interpretation.

The research provides a preliminary quantitative assessment of fluvial-network organization and basin morphometry across the Ergani–Çermik region. Further methodological validation, geological integration, and field-based investigation are necessary to develop stronger explanations of the observed geomorphological patterns.

# 12. Repository Structure

```text
Fluvial-Network-Organization-and-Valley-Morphometry/
│
├── Code.R
├── Ergani_Cermik_Geomorphometry_Results.xlsx
├── README.md
│
├── Fig01_Study_Area_Location_Map.png
├── Fig02_Elevation_Map.png
├── Fig03_Slope_Map.png
├── Fig04_Aspect_Map.png
├── Fig05_Hillshade_Map.png
├── Fig06_TPI_Map.png
├── Fig07_TRI_Map.png
├── Fig08_Local_Relief_Map.png
├── Fig09_Curvature_Map.png
├── Fig10_Flow_Direction_D8.png
├── Fig11_Flow_Accumulation_Log10.png
├── Fig12_Strahler_Drainage_Network.png
├── Fig13_Stream_Orientation_Rose_Diagram.png
├── Fig14_Selected_Subbasins_Map.png
├── Fig15_Valley_Slope_Comparison.png
├── Fig16_Asymmetry_Factor_AF.png
├── Fig17_Longitudinal_River_Profiles.png
├── Fig18_SL_Index_Profiles.png
├── Fig19_Correlation_Matrix_Pearson.png
├── Fig20_PCA_Biplot.png
└── Fig21_Hierarchical_Clustering_Dendrogram.png
```

# 13. Reproducibility

All analyses were implemented using R and RStudio.

The repository provides the analytical code, Excel-based results, and graphical outputs to support reproducibility and further methodological development.

**Author:** Ahmet Solmaz

**GitHub Repository:**  
https://github.com/ahmetsolmaz2134/Fluvial-Network-Organization-and-Valley-Morphometry-across-the-Ergani-ermik-Fold-Belt-T-rkiye

---

*All figure references use image files stored in the repository root. Numerical and methodological interpretations should be considered alongside the stated quality-control limitations.*
