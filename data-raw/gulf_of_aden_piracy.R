# This code creates a dataset of piracy attacks in the Gulf of Aden

# Load packages
pacman::p_load(sf, tidyverse)

# Specify the Gulf of Aden boundary
gulf_of_aden_boundary <- mregions2::mrp_get(
  "iho",
  cql_filter = "mrgid = 4265"
) |>
  select(name, mrgid, geometry) |>
  rename_with(str_to_title) |>
  write_sf(
    here::here("inst/extdata/gulf_of_aden_boundary.gml"),
    dataset_options = "XSISCHEMA=OFF"
  )

# taoyuan_bike_thefts <- read_csv("https://quality.data.gov.tw/dq_download_csv.php?nid=167673&md5_url=caf26dc46d53380083b2566764c796da")

# taoyuan_bike_thefts |>
#   rename(
#     offence_type    = `案件類型`,
#     occurrence_year = `發生年度`,
#     occurrence_date = `日期`,
#     agency_code     = `機關代碼`,
#     police_precinct = `管轄分局`,
#     police_station  = `管轄派出所`,
#     latitude        = `緯度`,
#     longitude       = `經度`
#   ) |>
#   mutate(
#     offence_type = case_match(
#       trimws(offence_type),
#       "自行車竊盜" ~ "Bicycle theft",
#       "機車竊盜"   ~ "Motorcycle theft",
#       "汽車竊盜"   ~ "Car theft",
#       "住宅竊盜"   ~ "Residential theft",
#       .default = offence_type
#     ),
#     occurrence_date = ymd(occurrence_date)
#   ) |>
#   filter(offence_type == "Bicycle theft") |>
#   st_as_sf(coords = c("longitude", "latitude"), crs = 4326)

gulf_of_aden_piracy <- read_csv(
  "https://github.com/newzealandpaul/Maritime-Pirate-Attacks/raw/refs/heads/main/data/csv/pirate_attacks.csv"
) |>
  select(
    date,
    longitude,
    latitude,
    attack_type,
    nearest_country,
    shore_dist_km = shore_distance
  ) |>
  st_as_sf(
    coords = c("longitude", "latitude"),
    crs = "EPSG:4326",
    remove = FALSE
  ) |>
  sfhotspot::hotspot_clip(gulf_of_aden_boundary, quiet = TRUE) |>
  st_drop_geometry() |>
  rename_with(str_to_camel) |>
  write_tsv(here::here("inst/extdata/gulf_of_aden_piracy.tsv.gz"))

# Save the same three datasets as compressed package data objects
usethis::use_data(
  gulf_of_aden_boundary,
  gulf_of_aden_piracy,
  overwrite = TRUE,
  compress = "xz"
)
