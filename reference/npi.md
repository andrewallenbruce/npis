# `npi` vector

Creates an integer vector that represents National Provider Identifiers

## Usage

``` r
npi(x = integer(), sort = FALSE, na.rm = FALSE)
```

## Arguments

- x:

  - For `npi()`: A numeric vector

  - For
    [`is_npi()`](https://andrewallenbruce.github.io/npis/reference/is_npi.md):
    An object to test.

- sort:

  default is FALSE; sort output

- na.rm:

  default is FALSE; remove NA values

## Value

An S3 vector of class `npi`

## Examples

``` r
(x <- npi(generate(1000L), sort = TRUE, na.rm = TRUE))
#> <npi[94]>
#>  [1] 1002931438 1022938389 1036300295 1080426814 1087338244 1088242395
#>  [7] 1104033042 1112957000 1130861648 1168740482 1174790992 1180260626
#> [13] 1192527715 1197712551 1222252995 1243451683 1259736134 1260495027
#> [19] 1268790346 1270592094 1282290943 1284980590 1295271070 1314035795
#> [25] 1316364680 1328528629 1338524519 1364288328 1395139094 1397821707
#> [31] 1398156749 1400436881 1404387262 1404438123 1417693276 1425918947
#> [37] 1435192343 1438235370 1440402661 1440755621 1441018870 1456553910
#> [43] 1519109668 1525404673 1531392946 1531938581 1539223044 1560069019
#> [49] 1570676746 1571995939 1581549965 1590020016 1590812735 1595477930
#>  [ reached 'max' / getOption("max.print") -- omitted 40 entries ]
is_npi(x)
#> [1] TRUE
tibble::tibble(npi = x)
#> # A tibble: 94 × 1
#>           npi
#>         <npi>
#>  1 1002931438
#>  2 1022938389
#>  3 1036300295
#>  4 1080426814
#>  5 1087338244
#>  6 1088242395
#>  7 1104033042
#>  8 1112957000
#>  9 1130861648
#> 10 1168740482
#> # ℹ 84 more rows
summary(x)
#>       Min.    1st Qu.     Median       Mean    3rd Qu.       Max. 
#> 1002931438 1314618016 1549646032 1546241483 1794505047 1998524395 
```
