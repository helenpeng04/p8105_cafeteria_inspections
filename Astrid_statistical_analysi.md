Statistical Analysis of School Cafeteria Violations
================
Astrid Xu
2026-12-04

Separate dataset for statistical analysis. Grouped cafeteria types into
public and private schools, extracted year and month from inspection
dates, and excluded records with missing key identifiers or group
information.

| year | school_sector |    n |
|:-----|:--------------|-----:|
| 2025 | Public        | 2785 |
| 2025 | Private       | 1291 |
| 2026 | Public        | 2638 |
| 2026 | Private       | 1186 |

Analyzed question: Distribution of food safety violation counts across
individual cafeteria inspections. Histogram: Visualize the distribution
of violation counts per inspection. Examine overall shape, skewness, and
frequency of zero violations.

| n_cafeterias | n_inspections | total_violations | mean_violations | median_violations | sd_violations | variance_violations | iqr_violations | min_violations | max_violations | pct_zero |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2274 | 7900 | 11586 | 1.47 | 1 | 1.58 | 2.49 | 2 | 0 | 13 | 32.7 |

![](Astrid_statistical_analysi_files/figure-gfm/unnamed-chunk-2-1.png)<!-- -->

Analyzed question: Association between school sector and critical
violations before and after adjusting for borough and year. Logistic
regression models

| model                         |     OR | conf.low | conf.high | p.value |
|:------------------------------|-------:|---------:|----------:|--------:|
| Unadjusted                    | 2.8181 |   2.5532 |    3.1112 |       0 |
| Adjusted for borough          | 2.7281 |   2.4670 |    3.0177 |       0 |
| Adjusted for borough and year | 2.7331 |   2.4712 |    3.0235 |       0 |

![](Astrid_statistical_analysi_files/figure-gfm/unnamed-chunk-3-1.png)<!-- -->

Analyzed question: Co-occurrence Analysis of Critical Violations. I was
really interested in like “if a cafeteria has a mouse problem, would it
also be more likely to have cockroaches? Or no effect?”, so I did this
co-occurrence overlapping analysis.

![](Astrid_statistical_analysi_files/figure-gfm/unnamed-chunk-5-1.png)<!-- -->
Mice appear to co-occur frequently with several other critical
violations, especially flies and other pests (111), contamination
protection problems (104), and improper cold food temperatures (98).

Analyze Question: Group comparisons (by borough and school type) of
violation counts and types. Side-by-side bar charts
![](Astrid_statistical_analysi_files/figure-gfm/unnamed-chunk-6-1.png)<!-- -->
