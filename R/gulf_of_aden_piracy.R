#' Reported piracy incidents in the Gulf of Aden
#'
#' A spatial subset of the Crime at Sea database of maritime piracy incidents
#' (1993–2020). The 388 reports within the Gulf of Aden boundary are dated
#' 10 February 1994 to 21 November 2017 and include attempted attacks.
#'
#' @format A data frame with 388 rows and 6 columns:
#' \describe{
#'   \item{date}{Date of the incident.}
#'   \item{longitude}{Incident longitude in decimal degrees (WGS 84).}
#'   \item{latitude}{Incident latitude in decimal degrees (WGS 84).}
#'   \item{attack_type}{Incident category as recorded in the source.}
#'   \item{nearest_country}{Three-letter country code for the country
#'     nearest the reported position.}
#'   \item{shore_dist_km}{Distance from the reported position to shore,
#'     in kilometres.}
#' }
#'
#' The stand-alone file is a gzip-compressed, tab-separated table:
#' <https://mpjashby.github.io/crimemappingdata/gulf_of_aden_piracy.tsv.gz>.
#'
#' Licence: Creative Commons Attribution 4.0 International (CC BY 4.0).
#'
#' @source Paul Benden, Alan Feng, Christopher Howell and Giulio Valentino
#' Dalla Riva, Crime at Sea: A Global Database of Maritime Pirate Attacks
#' (1993–2020). <https://doi.org/10.5334/johd.39>
#' @seealso [gulf_of_aden_boundary], a polygon showing the boundary of the Gulf
#' of Aden.
#' @examples
#' # Basemap tiles require internet access unless already cached.
#' if (interactive() || identical(Sys.getenv("IN_PKGDOWN"), "true")) {
#'   map_data <- sf::st_as_sf(
#'     gulf_of_aden_piracy,
#'     coords = c("longitude", "latitude"),
#'     crs = "EPSG:4326"
#'   )
#'
#'   sfhotspot::hotspot_map(
#'     map_data,
#'     basemap_type = "cartolight",
#'     colour = "red2",
#'     size = 0.6
#'   ) +
#'     ggplot2::geom_sf(data = gulf_of_aden_boundary, fill = NA, colour = "grey50")
#' }
"gulf_of_aden_piracy"
