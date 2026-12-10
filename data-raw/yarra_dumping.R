# This file creates a dataset of dumping incidents in Yarra, Australia, and
# associated boundaries

pacman::p_load(sf, tidyverse)

# Dumping incidents
# Source: https://data.gov.au/data/dataset/yarra-dumped-waste
yarra_dumping <- read_csv(
  "https://data.gov.au/data/dataset/a03ae98f-da63-4669-9abf-fef9947b666a/resource/467fcec1-fd07-407a-ae19-790262d2d6c7/download/yarra-dumped-waste.csv"
) |>
  # Keep only those rows representing incidents in 2018. Note that the `date`
  # column stores dates as a numeric value in YYYYMMDD format.
  filter(between(date, 20180101, 20181231), !is.na(suburb)) |>
  mutate(
    # Harmonise spelling of suburb name to facilitate joining with boundaries
    suburb = str_to_title(suburb),
    # Where `waste_type` contains multiple values separated by ';', replace
    # those values with 'Multiple waste types'
    # `volume_m3` is stored as text, so convert this to a number
    volume_m3 = parse_number(volume_m3),
    waste_type = case_when(
      str_detect(waste_type, "\\;") ~ "Multiple waste types",
      TRUE ~ waste_type
    )
  ) |>
  write_tsv(here::here("inst/extdata/yarra_dumping.tab.gz"))

# Suburb boundaries
# Source: https://data.gov.au/dataset/ds-dga-af33dd8c-0534-4e18-9245-fc64440f742e/details?q=suburb%20boundary
yarra_suburbs <- read_sf(
  "https://data.gov.au/geoserver/vic-suburb-locality-boundaries-geoscape-administrative-boundaries/wfs?request=GetFeature&typeName=ckan_af33dd8c_0534_4e18_9245_fc64440f742e&outputFormat=json"
) |>
  mutate(LOC_NAME = str_to_upper(LOC_NAME)) |>
  filter(
    LOC_NAME %in%
      c(
        "ABBOTSFORD",
        "ALPHINGTON",
        "BRUNSWICK EAST",
        "BURNLEY",
        "CARLTON",
        "CARLTON NORTH",
        "CLIFTON HILL",
        "COLLINGWOOD",
        "CREMORNE",
        "FAIRFIELD",
        "FITZROY",
        "FITZROY NORTH",
        "PRINCES HILL",
        "RICHMOND"
      )
  ) |>
  select(LOC_PID, LOC_NAME, geometry) |>
  write_sf(here::here("inst/extdata/yarra_suburbs.kml"))

# Save the same three datasets as compressed package data objects
usethis::use_data(
  yarra_dumping,
  yarra_suburbs,
  overwrite = TRUE,
  compress = "xz"
)
