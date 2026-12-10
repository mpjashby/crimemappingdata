#' Reported waste dumping in the City of Yarra, Victoria
#'
#' Waste dumping reports in the City of Yarra, Australia, in 2018. Each row
#' represents one report with a recorded suburb. Reports can be counted by
#' suburb and mapped using [yarra_suburbs].
#'
#' @format A data frame with 10,357 rows and 5 columns:
#' \describe{
#'   \item{date}{Recorded date as a number in YYYYMMDD format.}
#'   \item{time}{Recorded time of day.}
#'   \item{suburb}{Suburb name.}
#'   \item{waste_type}{Category of waste, or “Multiple waste types” for a mixture.}
#'   \item{volume_m3}{Recorded volume of waste in cubic metres.}
#' }
#'
#' The stand-alone file is a gzip-compressed, tab-separated table:
#' <https://mpjashby.github.io/crimemappingdata/yarra_dumping.tab.gz>.
#'
#' Licence: Creative Commons Attribution 4.0 International (CC BY 4.0).
#' <https://creativecommons.org/licenses/by/4.0/>.
#'
#' @source City of Yarra, Yarra Dumped Waste.
#' <https://data.gov.au/data/dataset/yarra-dumped-waste>
#' @seealso [yarra_suburbs], boundaries of the suburbs in the Yarra waste dumping reports.
#' @examples
#' sort(table(yarra_dumping$suburb), decreasing = TRUE)
"yarra_dumping"
