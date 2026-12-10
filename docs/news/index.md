# Changelog

## crimemappingdata 0.4.7

- Replaced the stand-alone Yarra suburb boundaries KML with a FlatGeobuf
  file so that `sf::read_sf()` preserves `LOC_PID` and `LOC_NAME`.

## crimemappingdata 0.4.6

- Added `edmonton_fire_inc`, fire-service calls in Edmonton in 2024, and
  `edmonton_nbhds`, the city’s neighbourhood boundaries.
- Added `yarra_dumping`, waste dumping reports in the City of Yarra in
  2018, and `yarra_suburbs`, boundaries of the suburbs recorded in those
  reports.

## crimemappingdata 0.4.5

- Updated column names in `gulf_of_aden_piracy` and
  `gulf_of_aden_boundary`.

## crimemappingdata 0.4.4

- Added new `gulf_of_aden_piracy` dataset of pirate attacks in the Gulf
  of Aden and associated `gulf_of_aden_boundary` dataset.

## crimemappingdata 0.4.3

- Added new boundary data `tempe_character_areas` to be used with the
  existing `tempe_opioid_calls`.
- Improved consistency of cross-referencing between datasets in
  documentation.
- Added runable examples for mapping each dataset.
- Reduced package download size be excluding unnecessary objects.

## crimemappingdata 0.4.2

- Extended the Polish crime and population datasets to cover 2022–24.

## crimemappingdata 0.4.1

- Added new area-level `poland_property_crime_counts` dataset and
  supporting `poland_population` and `poland_powiat_boundaries`
  datasets.

## crimemappingdata 0.4.0

- Added new `buenos_aires_robbery` point-level dataset and supporting
  `buenos_aires_barrios`, `buenos_aires_subte_lines` and
  `buenos_aires_subte_stations` datasets.
- Added new point-level `montreal_mefait` dataset.
- Added new point-level `retiro_homicides` dataset.

## crimemappingdata 0.3.1

- Added new `london_attacks` dataset.

## crimemappingdata 0.3.0

- Added new `germany_violence_counts` dataset.
- Added new `lancashire_asb` dataset and supporting
  `lancashire_districts`, `lancashire_wards` and `lancashire_ward_pop`
  datasets.

## crimemappingdata 0.2.1

- Added new `cincinnati_burglary` dataset.

## crimemappingdata 0.2.0

- Added new `nyc_homicides` dataset.

## crimemappingdata 0.1.1

- Fixed broken URL in `chicago_aggravated_assaults` dataset.

## crimemappingdata 0.1.0

- Initial package release.
