# Calls to opioid overdoses in Tempe, Arizona

Dataset of calls to emergency medical services in Tempe for suspected
opioid overdoses.

## Usage

``` r
tempe_opioid_calls
```

## Format

A data frame containing 3,379 rows and 5 columns:

- year:

  Year of incident

- incident_date:

  Date of incident

- narcan_given:

  Was naloxone given to the patient?

- latitude:

  Latitude

- longitude:

  Longitude

A version of this dataset is also available as a stand-alone file at
<https://mpjashby.github.io/crimemappingdata/tempe_opioid_calls.csv>.

This dataset has been cleaned to remove incidents with missing
co-ordinates. The co-ordinates in the original dataset have been rounded
to preserve the privacy of those involved: the City of Tempe estimates
the co-ordinates are accurate to with approximately 0.25 miles.

Licence: Creative Commons Attribution (CC-BY)

## Source

Open Tempe

## See also

[`tempe_character_areas`](https://pkgs.lesscrime.info/crimemappingdata/reference/tempe_character_areas.md):
Character Area boundaries in Tempe, Arizona.

## Examples

``` r
# Basemap tiles require internet access unless already cached.
if (interactive() || identical(Sys.getenv("IN_PKGDOWN"), "true")) {
  map_data <- sf::st_as_sf(
    tempe_opioid_calls,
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
