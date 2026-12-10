# Suburb boundaries for the City of Yarra, Victoria

Boundaries of the 14 suburbs recorded in the City of Yarra waste dumping
reports.

## Usage

``` r
yarra_suburbs
```

## Format

An sf object with 14 rows and 3 columns:

- LOC_PID:

  Locality identifier.

- LOC_NAME:

  Suburb or locality name.

- geometry:

  Suburb boundary in GDA94 (EPSG:4283).

The stand-alone file is a Keyhole Markup Language (KML) file:
<https://mpjashby.github.io/crimemappingdata/yarra_suburbs.kml>.

Licence: Creative Commons Attribution 4.0 International (CC BY 4.0).
<https://creativecommons.org/licenses/by/4.0/>.

## Source

Derived from Administrative Boundaries © Geoscape Australia, licensed by
the Commonwealth of Australia under CC BY 4.0.
<https://data.gov.au/dataset/ds-dga-af33dd8c-0534-4e18-9245-fc64440f742e/details>

## See also

[yarra_dumping](https://pkgs.lesscrime.info/crimemappingdata/reference/yarra_dumping.md),
waste dumping reports in the City of Yarra.

## Examples

``` r
# Basemap tiles require internet access unless already cached.
if (interactive() || identical(Sys.getenv("IN_PKGDOWN"), "true")) {
  sfhotspot::hotspot_map(
    yarra_suburbs,
    basemap_type = "cartolight",
    colour = "red2",
    fill = NA,
    size = 0.3
  )
}
```
