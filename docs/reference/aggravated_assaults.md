# Aggravated assaults in Austin in 2019

Dataset of aggravated assaults in Austin, TX, in 2019.

## Usage

``` r
aggravated_assaults
```

## Format

A data frame containing 8,696 rows and 5 columns:

- date:

  A date-time

- longitude:

  Longitude

- latitude:

  Latitude

- location_type:

  Type of place

- location_category:

  More-detailed type of place

A version of this dataset is also available as a stand-alone file at
<https://mpjashby.github.io/crimemappingdata/aggravated_assaults.xlsx>
but the contents of the stand-alone file differ from the contents of the
package dataset. The stand-alone file is an Excel (`.xlsx`) file
containing three sheets: one each containing data (in the same format as
above) for Austin, TX (the data in the package dataset), Fort Worth, TX,
and Seattle, WA.

Licence: Creative Commons Attribution
<https://creativecommons.org/licenses/by/4.0/>

## Source

`crimedata` package <http://pkgs.lesscrime.info/crimedata/>

## Examples

``` r
# Basemap tiles require internet access unless already cached.
if (interactive() || identical(Sys.getenv("IN_PKGDOWN"), "true")) {
  map_data <- sf::st_as_sf(
    aggravated_assaults,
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
