# This file creates a dataset of fires in Edmonton, Canada, and associated
# boundary datasets. The original incident data is behind a web form so it is
# downloaded from https://data.edmonton.ca/d/7hsn-idqi and stored in
# `data-raw/raw` for use here

pacman::p_load(sf, writexl, tidyverse)

# Incident data
edmonton_fire_inc <- here::here(
  "data-raw/raw/Fire_Response_Current_and_Historical_20261209.csv"
) |>
  read_csv() |>
  janitor::clean_names() |>
  filter(
    dispatch_year == 2024,
    event_type_group %in% c("AL", "FR", "HZ", "OF", "RC", "TA", "VF")
  ) |>
  select(
    event_number,
    dispatch_year,
    dispatch_month,
    dispatch_day,
    dispatch_date = dispatch_date_date,
    dispatch_time,
    event_duration_mins,
    event_description,
    longitude,
    latitude
  ) |>
  mutate(
    event_description = if_else(
      event_description == "FIRE",
      "indoor fire",
      str_to_lower(event_description)
    )
  ) |>
  rename_with(str_to_upper) |>
  write_xlsx(here::here("inst/extdata/edmonton_fire_inc.xlsx"))


# Neighbourhoods
# Source: https://data.edmonton.ca/d/65fr-66s6
edmonton_nbhds <- read_sf(
  "https://data.edmonton.ca/resource/65fr-66s6.geojson"
) |>
  # Transform data to use local co-ordinate reference system
  st_transform("EPSG:3780") |>
  select(name, district, geometry) |>
  rename_with(str_to_camel) |>
  write_sf(str_glue("{tempdir()}/edmonton_nbhds.shp"))

# Zip the shapefile components
old_wd <- getwd()
setwd(tempdir())
zip(
  zipfile = here::here("inst/extdata/edmonton_nbhds.zip"),
  files = dir(tempdir(), pattern = "edmonton_nbhds")
)
setwd(old_wd)

# Save the same three datasets as compressed package data objects
usethis::use_data(
  edmonton_fire_inc,
  edmonton_nbhds,
  overwrite = TRUE,
  compress = "xz"
)
