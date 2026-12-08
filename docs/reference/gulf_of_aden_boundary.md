# Boundary of the Gulf of Aden

The Gulf of Aden polygon from the Marine Regions IHO Sea Areas dataset,
based on the International Hydrographic Organization's 1953 publication
Limits of Oceans and Seas.

## Usage

``` r
gulf_of_aden_boundary
```

## Format

An sf object with 1 row and 3 columns:

- Name:

  Name of the sea area.

- Mrgid:

  Marine Regions geographic identifier.

- Geometry:

  Polygon geometry in WGS 84 (EPSG:4326).

The stand-alone file is available in Geography Markup Language (GML)
format:
<https://mpjashby.github.io/crimemappingdata/gulf_of_aden_boundary.gml>.

Licence: Creative Commons Attribution-NonCommercial-ShareAlike 4.0
International (CC BY-NC-SA 4.0).

## Source

Flanders Marine Institute (2018). IHO Sea Areas, version 3.
<https://doi.org/10.14284/323>

## See also

[gulf_of_aden_piracy](https://pkgs.lesscrime.info/crimemappingdata/reference/gulf_of_aden_piracy.md),
piracy reports within this boundary.

## Examples

``` r
# Basemap tiles require internet access unless already cached.
if (interactive() || identical(Sys.getenv("IN_PKGDOWN"), "true")) {
  sfhotspot::hotspot_map(
    gulf_of_aden_boundary,
    basemap_type = "cartolight",
    colour = "red2",
    fill = NA,
    size = 0.3
  )
}
```
