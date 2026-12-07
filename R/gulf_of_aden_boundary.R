#' Boundary of the Gulf of Aden
#'
#' The Gulf of Aden polygon from the Marine Regions IHO Sea Areas dataset,
#' based on the International Hydrographic Organization's 1953 publication
#' Limits of Oceans and Seas.
#'
#' @format An sf object with 1 row and 3 columns:
#' \describe{
#'   \item{name}{Name of the sea area.}
#'   \item{mrgid}{Marine Regions geographic identifier.}
#'   \item{geometry}{Polygon geometry in WGS 84 (EPSG:4326).}
#' }
#'
#' The stand-alone file is available in Geography Markup Language (GML)
#' format: <https://mpjashby.github.io/crimemappingdata/gulf_of_aden_boundary.gml>.
#'
#' Licence: Creative Commons Attribution-NonCommercial-ShareAlike 4.0
#' International (CC BY-NC-SA 4.0).
#'
#' @source Flanders Marine Institute (2018). IHO Sea Areas, version 3.
#' <https://doi.org/10.14284/323>
#' @seealso [gulf_of_aden_piracy], piracy reports within this boundary.
#' @examples
#' # Basemap tiles require internet access unless already cached.
#' if (interactive() || identical(Sys.getenv("IN_PKGDOWN"), "true")) {
#'   sfhotspot::hotspot_map(
#'     gulf_of_aden_boundary,
#'     basemap_type = "cartolight",
#'     colour = "red2",
#'     fill = NA,
#'     size = 0.3
#'   )
#' }
"gulf_of_aden_boundary"
