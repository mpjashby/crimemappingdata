# Reported waste dumping in the City of Yarra, Victoria

Waste dumping reports in the City of Yarra, Australia, in 2018. Each row
represents one report with a recorded suburb. Reports can be counted by
suburb and mapped using
[yarra_suburbs](https://pkgs.lesscrime.info/crimemappingdata/reference/yarra_suburbs.md).

## Usage

``` r
yarra_dumping
```

## Format

A data frame with 10,357 rows and 5 columns:

- date:

  Recorded date as a number in YYYYMMDD format.

- time:

  Recorded time of day.

- suburb:

  Suburb name.

- waste_type:

  Category of waste, or “Multiple waste types” for a mixture.

- volume_m3:

  Recorded volume of waste in cubic metres.

The stand-alone file is a gzip-compressed, tab-separated table:
<https://mpjashby.github.io/crimemappingdata/yarra_dumping.tab.gz>.

Licence: Creative Commons Attribution 4.0 International (CC BY 4.0).
<https://creativecommons.org/licenses/by/4.0/>.

## Source

City of Yarra, Yarra Dumped Waste.
<https://data.gov.au/data/dataset/yarra-dumped-waste>

## See also

[yarra_suburbs](https://pkgs.lesscrime.info/crimemappingdata/reference/yarra_suburbs.md),
boundaries of the suburbs in the Yarra waste dumping reports.

## Examples

``` r
sort(table(yarra_dumping$suburb), decreasing = TRUE)
#> 
#>       Richmond        Fitzroy     Abbotsford    Collingwood  Fitzroy North 
#>           2983           1900           1408           1149           1098 
#>  Carlton North   Clifton Hill   Princes Hill       Cremorne     Alphington 
#>            705            383            235            169            167 
#>        Burnley      Fairfield Brunswick East        Carlton 
#>            134             21              3              2 
```
