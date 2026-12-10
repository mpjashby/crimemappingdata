#' Fire-service calls in Edmonton, Alberta
#'
#' Selected incidents attended by Edmonton Fire Rescue Services in 2024.
#' The data cover alarms, hazardous materials, indoor fires, motor vehicle
#' incidents, outside fires, rescues and vehicle fires.
#'
#' @format A data frame with 33,070 rows and 10 columns:
#' \describe{
#'   \item{EVENT_NUMBER}{Incident identifier.}
#'   \item{DISPATCH_YEAR}{Year of dispatch.}
#'   \item{DISPATCH_MONTH}{Month of dispatch (1 to 12).}
#'   \item{DISPATCH_DAY}{Day of the month of dispatch.}
#'   \item{DISPATCH_DATE}{Date of dispatch.}
#'   \item{DISPATCH_TIME}{Time of dispatch (HH:MM:SS).}
#'   \item{EVENT_DURATION_MINS}{Minutes from dispatch to event closure.}
#'   \item{EVENT_DESCRIPTION}{Type of incident.}
#'   \item{LONGITUDE}{Approximate incident longitude in decimal degrees.}
#'   \item{LATITUDE}{Approximate incident latitude in decimal degrees.}
#' }
#'
#' The stand-alone file is an Excel workbook:
#' <https://mpjashby.github.io/crimemappingdata/edmonton_fire_inc.xlsx>.
#'
#' Licence: Open Government Licence - Edmonton, version 1.0.
#' <https://data.edmonton.ca/stories/s/Open-Government-Licence-Edmonton/msh8-if28/>.
#'
#' @source City of Edmonton, Fire Response Current and Historical.
#' <https://data.edmonton.ca/d/7hsn-idqi>
#' @seealso [edmonton_nbhds], neighbourhood boundaries in Edmonton.
#' @examples
#' # Basemap tiles require internet access unless already cached.
#' if (interactive() || identical(Sys.getenv("IN_PKGDOWN"), "true")) {
#'   # Three calls have no recorded co-ordinates.
#'   located_calls <- subset(edmonton_fire_inc, !is.na(LONGITUDE) & !is.na(LATITUDE))
#'   map_data <- sf::st_as_sf(
#'     located_calls,
#'     coords = c("LONGITUDE", "LATITUDE"),
#'     crs = "EPSG:4326"
#'   )
#'
#'   sfhotspot::hotspot_map(
#'     map_data,
#'     basemap_type = "cartolight",
#'     colour = "red2",
#'     size = 0.6
#'   )
#' }
"edmonton_fire_inc"
