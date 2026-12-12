Temporal Trends
================
Yuyi Lin
2026-12-04

## create month variable and public/private variable

## Inspections per month

- counts vary from 145 to 522 a month, with fewer inspections in late
  summer (also because november 2026 count data is not yet complete), so
  decided to use proportions
- **write knit::knitr later**

<!-- -->

    ## # A tibble: 23 × 2
    ##    month      n_inspections
    ##    <date>             <int>
    ##  1 2025-01-01           251
    ##  2 2025-02-01           282
    ##  3 2025-03-01           382
    ##  4 2025-04-01           357
    ##  5 2025-05-01           447
    ##  6 2025-06-01           479
    ##  7 2025-07-01           413
    ##  8 2025-08-01           203
    ##  9 2025-09-01           254
    ## 10 2025-10-01           398
    ## # ℹ 13 more rows

## Proportion of inspections with critical violations by borough and by school type

- shows borough’s monthly share of inspections with at least one
  critical violation
- looks like brooklyn has the largest proportion, with manhattan
  surpassing brooklyn near end of 2026
- private schools have a larger share of inspections with a critical
  violation than public schools almost every month
- **number of inspections per public vs private school, are some schools
  are inspected more often and that’s what causing the private school
  proportion with critical violation; if violation, then more repeat
  inspections (of those who have violations, how many months later was
  their next inspection)**

<img src="yuyi.temporal_trends_files/figure-gfm/unnamed-chunk-3-1.png" alt="" width="90%" /><img src="yuyi.temporal_trends_files/figure-gfm/unnamed-chunk-3-2.png" alt="" width="90%" />

## Proportion of Inspections with Critical Violation (2025 vs 2026)

- scratch this table out

| borough       | 2025-01-01 | 2026-01-01 |
|:--------------|-----------:|-----------:|
| Bronx         |      0.277 |      0.285 |
| Brooklyn      |      0.438 |      0.370 |
| Manhattan     |      0.381 |      0.373 |
| Queens        |      0.344 |      0.316 |
| Staten Island |      0.310 |      0.173 |

## severity over time

- table: counts citations by severity level each year
- bar chart: shows this visually, but split into months instead of year

| year       |  AV |    C |  CH |  CP |    G |  NV |
|:-----------|----:|-----:|----:|----:|-----:|----:|
| 2025-01-01 | 184 | 1691 | 449 | 120 | 3582 |  14 |
| 2026-01-01 | 137 | 1227 | 406 | 141 | 3632 |   3 |

## severity by month

<img src="yuyi.temporal_trends_files/figure-gfm/unnamed-chunk-6-1.png" alt="" width="90%" />

## Did the most common critical violations become more or less common from 2025 to 2026?

- top 5 most common critical codes and plotted against month

| violation_code | 2025-01-01 | 2026-01-01 |
|:---------------|-----------:|-----------:|
| 02G            |      0.061 |      0.059 |
| 04A            |      0.045 |      0.035 |
| 04L            |      0.147 |      0.106 |
| 04N            |      0.055 |      0.032 |
| 06C            |      0.062 |      0.058 |

<img src="yuyi.temporal_trends_files/figure-gfm/unnamed-chunk-8-1.png" alt="" width="90%" />
