# crimemappingdata

The crimemappingdata package contains a variety of datasets that are
useful in learning crime mapping. These datasets are used in the book
[*Learn Crime Mapping with
R*](https://books.lesscrime.info/learncrimemapping/) but are also
available for use by anyone else in accordance with the licence shown in
the documentation for each dataset.

## Installation

You can install crimemappingdata from
[GitHub](https://github.com/mpjashby/crimemappingdata/) with:

``` r

if (!requireNamespace("remotes")) install.packages("remotes")
remotes::install_github("mpjashby/crimemappingdata")
```

## Available datasets

The following datasets are available, both as:

- R data that can be called using the
  [`data()`](https://rdrr.io/r/utils/data.html) function,
  e.g. `data(aggravated_assaults)`, and
- stand-alone files that can be downloaded in the formats shown below.

See the manual page for each dataset
(e.g. [`?aggravated_assaults`](https://pkgs.lesscrime.info/crimemappingdata/reference/aggravated_assaults.md))
for the corresponding stand-alone file URL. Different stand-alone
datasets are provided in different file formats (including spatial and
non-spatial formats) to give the opportunity for students to practice
loading files of different types (e.g. using
[`readr::read_csv()`](https://readr.tidyverse.org/reference/read_delim.html)
or
[`readxl::read_excel()`](https://readxl.tidyverse.org/reference/read_excel.html)).

![World map showing the locations of the datasets included in the
package.](reference/figures/dataset_coords.png)

World map showing the locations of the datasets included in the package.

| Dataset | Description | Format |
|:---|:---|:---|
| [`aggravated_assaults`](https://pkgs.lesscrime.info/crimemappingdata/reference/aggravated_assaults.html) |  | `.xlsx` |
| [`bronx_shootings`](https://pkgs.lesscrime.info/crimemappingdata/reference/bronx_shootings.html) |  | `.csv` |
| [`buenos_aires_barrios`](https://pkgs.lesscrime.info/crimemappingdata/reference/buenos_aires_barrios.html) |  | `.gpkg` |
| [`buenos_aires_robbery`](https://pkgs.lesscrime.info/crimemappingdata/reference/buenos_aires_robbery.html) |  | `.csv` |
| [`buenos_aires_subte_lines`](https://pkgs.lesscrime.info/crimemappingdata/reference/buenos_aires_subte_lines.html) |  | `.gpkg` |
| [`buenos_aires_subte_stations`](https://pkgs.lesscrime.info/crimemappingdata/reference/buenos_aires_subte_stations.html) |  | `.gpkg` |
| [`cdmx_alcaldias`](https://pkgs.lesscrime.info/crimemappingdata/reference/cdmx_alcaldias.html) |  | `.gpkg` |
| [`cdmx_car_jacking`](https://pkgs.lesscrime.info/crimemappingdata/reference/cdmx_car_jacking.html) |  | `.gpkg` |
| [`chicago_aggravated_assaults`](https://pkgs.lesscrime.info/crimemappingdata/reference/chicago_aggravated_assaults.html) |  | `.csv.gz` |
| [`chicago_police_districts`](https://pkgs.lesscrime.info/crimemappingdata/reference/chicago_police_districts.html) |  | `.kml` |
| [`cincinnati_burglary`](https://pkgs.lesscrime.info/crimemappingdata/reference/cincinnati_burglary.html) |  | `.csv.gz` |
| [`czechia_collisions`](https://pkgs.lesscrime.info/crimemappingdata/reference/czechia_collisions.html) |  | `.gpkg` |
| [`czechia_mcycle_thefts`](https://pkgs.lesscrime.info/crimemappingdata/reference/czechia_mcycle_thefts.html) |  | `.gpkg` |
| [`downtown_homicides`](https://pkgs.lesscrime.info/crimemappingdata/reference/downtown_homicides.html) |  | `.csv` |
| [`downtown_homicides`](https://pkgs.lesscrime.info/crimemappingdata/reference/downtown_homicides.html) |  | `.gpkg` |
| [`glenrose_heights_homicides`](https://pkgs.lesscrime.info/crimemappingdata/reference/glenrose_heights_homicides.html) |  | `.csv` |
| [`glenrose_heights_homicides`](https://pkgs.lesscrime.info/crimemappingdata/reference/glenrose_heights_homicides.html) |  | `.gpkg` |
| [`gulf_of_aden_boundary`](https://pkgs.lesscrime.info/crimemappingdata/reference/gulf_of_aden_boundary.html) |  | `.gml` |
| [`gulf_of_aden_piracy`](https://pkgs.lesscrime.info/crimemappingdata/reference/gulf_of_aden_piracy.html) |  | `.tsv.gz` |
| [`hungerford_shootings`](https://pkgs.lesscrime.info/crimemappingdata/reference/hungerford_shootings.html) |  | `.csv` |
| [`japan_prefectures`](https://pkgs.lesscrime.info/crimemappingdata/reference/japan_prefectures.html) |  | `.gpkg` |
| [`japan_violence_counts`](https://pkgs.lesscrime.info/crimemappingdata/reference/japan_violence_counts.html) |  | `.rds` |
| [`lancashire_asb`](https://pkgs.lesscrime.info/crimemappingdata/reference/lancashire_asb.html) |  | `.tab` |
| [`lancashire_districts`](https://pkgs.lesscrime.info/crimemappingdata/reference/lancashire_districts.html) |  | `.geojson` |
| [`lancashire_ward_pop`](https://pkgs.lesscrime.info/crimemappingdata/reference/lancashire_ward_pop.html) |  | `.xlsx` |
| [`lancashire_wards`](https://pkgs.lesscrime.info/crimemappingdata/reference/lancashire_wards.html) |  | `.gpkg` |
| [`london_attacks`](https://pkgs.lesscrime.info/crimemappingdata/reference/london_attacks.html) |  | `.csv` |
| [`london_crimes`](https://pkgs.lesscrime.info/crimemappingdata/reference/london_crimes.html) |  | `.zip` |
| [`malaysia_violence_counts`](https://pkgs.lesscrime.info/crimemappingdata/reference/malaysia_violence_counts.html) |  | `.rds` |
| [`medellin_homicides`](https://pkgs.lesscrime.info/crimemappingdata/reference/medellin_homicides.html) |  | `.csv` |
| [`medellin_metro_lines`](https://pkgs.lesscrime.info/crimemappingdata/reference/medellin_metro_lines.html) |  | `.zip` |
| [`medellin_metro_stns`](https://pkgs.lesscrime.info/crimemappingdata/reference/medellin_metro_stns.html) |  | `.csv` |
| [`montreal_mefait`](https://pkgs.lesscrime.info/crimemappingdata/reference/montreal_mefait.html) |  | `.csv.gz` |
| [`northants_burglary_counts`](https://pkgs.lesscrime.info/crimemappingdata/reference/northants_burglary_counts.html) |  | `.rds` |
| [`northumbria_asb`](https://pkgs.lesscrime.info/crimemappingdata/reference/northumbria_asb.html) |  | `.tab` |
| [`northumbria_districts`](https://pkgs.lesscrime.info/crimemappingdata/reference/northumbria_districts.html) |  | `.geojson` |
| [`northumbria_ward_pop`](https://pkgs.lesscrime.info/crimemappingdata/reference/northumbria_ward_pop.html) |  | `.xlsx` |
| [`northumbria_wards`](https://pkgs.lesscrime.info/crimemappingdata/reference/northumbria_wards.html) |  | `.gpkg` |
| [`nottingham_burglary`](https://pkgs.lesscrime.info/crimemappingdata/reference/nottingham_burglary.html) |  | `.csv.gz` |
| [`nottingham_robbery`](https://pkgs.lesscrime.info/crimemappingdata/reference/nottingham_robbery.html) |  | `.csv.gz` |
| [`nottingham_wards`](https://pkgs.lesscrime.info/crimemappingdata/reference/nottingham_wards.html) |  | `.gpkg` |
| [`nyc_homicides`](https://pkgs.lesscrime.info/crimemappingdata/reference/nyc_homicides.html) |  | `.csv` |
| [`nyc_precincts`](https://pkgs.lesscrime.info/crimemappingdata/reference/nyc_precincts.html) |  | `.gpkg` |
| [`nyc_shootings`](https://pkgs.lesscrime.info/crimemappingdata/reference/nyc_shootings.html) |  | `.csv` |
| [`poland_population`](https://pkgs.lesscrime.info/crimemappingdata/reference/poland_population.html) |  | `.tsv` |
| [`poland_powiat_boundaries`](https://pkgs.lesscrime.info/crimemappingdata/reference/poland_powiat_boundaries.html) |  | `.gpkg` |
| [`poland_property_crime_counts`](https://pkgs.lesscrime.info/crimemappingdata/reference/poland_property_crime_counts.html) |  | `.xlsx` |
| [`qld_police_divisions`](https://pkgs.lesscrime.info/crimemappingdata/reference/qld_police_divisions.html) |  | `.gpkg` |
| [`qld_population`](https://pkgs.lesscrime.info/crimemappingdata/reference/qld_population.html) |  | `.csv.gz` |
| [`qld_stalking`](https://pkgs.lesscrime.info/crimemappingdata/reference/qld_stalking.html) |  | `.xlsx` |
| [`retiro_homicides`](https://pkgs.lesscrime.info/crimemappingdata/reference/retiro_homicides.html) |  | `.csv` |
| [`san_francisco_robbery`](https://pkgs.lesscrime.info/crimemappingdata/reference/san_francisco_robbery.html) |  | `.csv` |
| [`sao_paulo_homicides`](https://pkgs.lesscrime.info/crimemappingdata/reference/sao_paulo_homicides.html) |  | `.xlsx` |
| [`sao_paulo_muni`](https://pkgs.lesscrime.info/crimemappingdata/reference/sao_paulo_muni.html) |  | `.geojson` |
| [`tempe_character_areas`](https://pkgs.lesscrime.info/crimemappingdata/reference/tempe_character_areas.html) |  | `.gml` |
| [`tempe_opioid_calls`](https://pkgs.lesscrime.info/crimemappingdata/reference/tempe_opioid_calls.html) |  | `.csv` |
| [`uttar_pradesh_districts`](https://pkgs.lesscrime.info/crimemappingdata/reference/uttar_pradesh_districts.html) |  | `.gpkg` |
| [`uttar_pradesh_murders`](https://pkgs.lesscrime.info/crimemappingdata/reference/uttar_pradesh_murders.html) |  | `.csv` |
| [`uttar_pradesh_population`](https://pkgs.lesscrime.info/crimemappingdata/reference/uttar_pradesh_population.html) |  | `.csv` |
| [`vancouver_thefts`](https://pkgs.lesscrime.info/crimemappingdata/reference/vancouver_thefts.html) |  | `.csv.gz` |

Note that gzipped CSV files (with the file extension `.csv.gz`) can be
opened using
[`readr::read_csv()`](https://readr.tidyverse.org/reference/read_delim.html)
and functions from other packages, but not `base::read.csv()`.

You can find more details about each dataset in the vignette
[`vignette("dataset_summary")`](https://pkgs.lesscrime.info/crimemappingdata/articles/dataset_summary.md).

## Using the data in teaching

For suggestions on how to use the data in this package for teaching, as
well as details of each dataset, see the vignette
[`vignette("teaching")`](https://pkgs.lesscrime.info/crimemappingdata/articles/teaching.md).

## Data licences

This package is licensed under the MIT Licence, but the individual
datasets have been licensed by the data provider using a variety of
different open-data licences. Check the manual page for each dataset for
details of the relevant licence. Users are responsible for using the
data in accordance with the applicable licence for a dataset.
