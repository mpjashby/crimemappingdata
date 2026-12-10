#' Neighbourhood boundaries in Edmonton, Alberta
#'
#' Boundaries of Edmonton neighbourhoods and the planning districts to which
#' they belong.
#'
#' @format An sf object with 407 rows and 3 columns:
#' \describe{
#'   \item{name}{Neighbourhood name.}
#'   \item{district}{District name.}
#'   \item{geometry}{Neighbourhood boundary in NAD83(CSRS) / Alberta 3TM ref merid 114 W (EPSG:3780).}
#' }
#'
#' The stand-alone file is a zipped shapefile:
#' <https://mpjashby.github.io/crimemappingdata/edmonton_nbhds.zip>.
#'
#' Licence: Open Government Licence - Edmonton, version 1.0.
#' <https://data.edmonton.ca/stories/s/Open-Government-Licence-Edmonton/msh8-if28/>.
#'
#' @source City of Edmonton, neighbourhood boundaries.
#' <https://data.edmonton.ca/d/65fr-66s6>
#' @seealso [edmonton_fire_inc], fire-service calls in Edmonton.
#' @examples
#' # Basemap tiles require internet access unless already cached.
#' if (interactive() || identical(Sys.getenv("IN_PKGDOWN"), "true")) {
#'   sfhotspot::hotspot_map(
#'     edmonton_nbhds,
#'     basemap_type = "cartolight",
#'     colour = "red2",
#'     fill = NA,
#'     size = 0.3
#'   )
#' }
"edmonton_nbhds"
