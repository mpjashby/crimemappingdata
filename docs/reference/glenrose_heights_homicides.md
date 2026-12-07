# Homicides in Glenrose Heights in 2019

Dataset of the four homicides that occurred in the Glenrose Heights
neighbourhood of Atlanta, GA, in 2019.

## Usage

``` r
glenrose_heights_homicides
```

## Format

A data frame with four rows and four columns:

- report_number:

  A reference number

- label:

  A pre-formatted label giving address and date/time

- longitude:

  Longitude

- latitude:

  Latitude

This dataset is also available as a stand-alone file in two formats: in
CSV format at
<https://mpjashby.github.io/crimemappingdata/glenrose_heights_homicides.csv>
and in GeoPackage format at
<https://mpjashby.github.io/crimemappingdata/glenrose_heights_homicides.gpkg>

Licence: public domain

## Source

Atlanta Police Department

## See also

[`downtown_homicides`](https://pkgs.lesscrime.info/crimemappingdata/reference/downtown_homicides.md):
Homicides in downtown Atlanta in 2019.

## Examples

``` r
# Basemap tiles require internet access unless already cached.
if (interactive() || identical(Sys.getenv("IN_PKGDOWN"), "true")) {
  map_data <- sf::st_as_sf(
    glenrose_heights_homicides,
    coords = c("longitude", "latitude"),
    crs = "EPSG:4326"
  )

  sfhotspot::hotspot_map(
    map_data,
    basemap_type = "cartolight",
    colour = "red2",
    size = 0.6
  )
}
#> 1 could not be loaded for type cartolight
#> Error in (function (type = "osm", zoom = NULL, zoomin = -2, forcedownload = FALSE,     cachedir = NULL, progress = c("text", "none"), quiet = TRUE,     interpolate = TRUE, data = NULL, mapping = NULL, alpha = 1,     api_key = NULL) {    progress <- match.arg(progress)    if (!is.null(zoom)) {        zoomin <- 0    }    if (is.null(data)) {        if (is.null(zoom)) {            data <- data.frame(type = type, zoomin = zoomin,                 stringsAsFactors = FALSE)            mapping <- ggplot2::aes(type = type, zoomin = zoomin)        }        else {            data <- data.frame(type = type, zoom = zoom, zoomin = zoomin,                 stringsAsFactors = FALSE)            mapping <- ggplot2::aes(type = type, zoom = zoom,                 zoomin = zoomin)        }    }    c(ggplot2::layer(data = data, mapping = mapping, geom = GeomMapTile,         stat = "identity", position = "identity", params = list(forcedownload = forcedownload,             cachedir = cachedir, progress = progress, quiet = quiet,             interpolate = interpolate, alpha = alpha, api_key = api_key),         inherit.aes = FALSE, show.legend = FALSE), ggplot2::geom_sf(data = sf::st_sfc(sf::st_point(),         crs = sf::st_crs(3857)), inherit.aes = FALSE, show.legend = FALSE))})(type = "cartolight", zoom = NULL, zoomin = 0, progress = "none"): Problem while converting geom to grob.
#> ℹ Error occurred in the 1st layer.
#> Caused by error in `seq_len()`:
#> ! argument must be coercible to non-negative integer
```
