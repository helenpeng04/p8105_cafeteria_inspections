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

Basic descriptives:

| school_sector | n_cafeterias | n_inspections | total_violations | mean_violations | n_zero | pct_zero | n_critical | pct_critical | mean_inspections |
|:---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Public | 1468 | 5423 | 6380 | 1.18 | 2057 | 37.93 | 1490 | 27.48 | 3.69 |
| Private | 806 | 2477 | 5206 | 2.10 | 526 | 21.24 | 1279 | 51.64 | 3.07 |

We reviewed 7,900 food safety inspections across 2,274 school cafeterias
in NYC, with a total of 11,586 violations recorded. Interestingly,
public school cafeterias were inspected more frequently than private
school cafeterias (3.69 vs. 3.07 inspections per cafeteria),but private
school cafeterias had almost twice as many violations per inspection
(2.10 vs. 1.18), and critical violations were identified in 51.64% of
private school inspections compared to 27.48% of public school
inspections.

Frequency check:

| school_sector | n_inspections | n_cafeterias | mean_violations | mean_pct_critical |
|:--------------|--------------:|-------------:|----------------:|------------------:|
| Public        |             1 |           31 |            1.03 |             35.48 |
| Public        |             2 |           31 |            0.71 |             16.13 |
| Public        |             3 |          418 |            0.93 |             22.09 |
| Public        |             4 |          867 |            1.18 |             27.05 |
| Public        |             5 |          118 |            1.70 |             41.36 |
| Public        |             6 |            3 |            2.11 |             55.56 |
| Private       |             1 |           53 |            2.04 |             56.60 |
| Private       |             2 |          118 |            2.24 |             57.20 |
| Private       |             3 |          399 |            1.81 |             47.79 |
| Private       |             4 |          197 |            2.20 |             51.14 |
| Private       |             5 |           33 |            3.00 |             64.24 |
| Private       |             6 |            4 |            3.62 |             79.17 |
| Private       |             7 |            2 |            6.14 |            100.00 |

We initially wondered whether this difference could be explained by how
frequently cafeterias were inspected. However, even when comparing
cafeterias that received the same number of inspections, private school
cafeterias consistently had more violations and higher percentages of
inspections with critical violations.

Analyzed question: Distribution of food safety violation counts across
individual cafeteria inspections. Histogram: Visualize the distribution
of violation counts per inspection. Examine overall shape, skewness, and
frequency of zero violations.

| n_cafeterias | n_inspections | total_violations | mean_violations | median_violations | sd_violations | variance_violations | iqr_violations | min_violations | max_violations | pct_zero |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 2274 | 7900 | 11586 | 1.47 | 1 | 1.58 | 2.49 | 2 | 0 | 13 | 32.7 |

![](Astrid_statistical_analysi_files/figure-gfm/unnamed-chunk-4-1.png)<!-- -->
Most cafeteria inspections identified zero to two food safety
violations, and approximately one-third of all inspections found no
violations at all. But a small number of inspections identified multiple
food safety problems, with up to 13 violations recorded during a single
inspection.

Analyzed question: Association between school sector and critical
violations before and after adjusting for borough and year. Logistic
regression models

| model                         |     OR | conf.low | conf.high | p.value |
|:------------------------------|-------:|---------:|----------:|--------:|
| Unadjusted                    | 2.8181 |   2.5532 |    3.1112 |       0 |
| Adjusted for borough          | 2.7281 |   2.4670 |    3.0177 |       0 |
| Adjusted for borough and year | 2.7331 |   2.4712 |    3.0235 |       0 |

![](Astrid_statistical_analysi_files/figure-gfm/unnamed-chunk-5-1.png)<!-- -->
We found that private school cafeterias had 2.82 times the odds of
having at least one critical violation compared to public school
cafeterias. After adjusting for borough, the OR decreased slightly to
2.73, while further adjusting for year had almost no impact on the
result. The association remained statistically significant (p \< 0.001),
suggesting that differences in borough and inspection year do not
substantially explain the higher odds of critical violations in private
school cafeterias.

| term                 | estimate | std.error | statistic | p.value |     OR |
|:---------------------|---------:|----------:|----------:|--------:|-------:|
| (Intercept)          |  -1.3652 |    0.1149 |  -11.8806 |  0.0000 | 0.2553 |
| school_sectorPrivate |   1.1038 |    0.0938 |   11.7642 |  0.0000 | 3.0155 |
| boroughBrooklyn      |   0.3604 |    0.1208 |    2.9824 |  0.0029 | 1.4339 |
| boroughManhattan     |   0.2572 |    0.1439 |    1.7881 |  0.0738 | 1.2933 |
| boroughQueens        |   0.1098 |    0.1362 |    0.8056 |  0.4205 | 1.1160 |
| boroughStaten Island |  -0.0880 |    0.2020 |   -0.4356 |  0.6632 | 0.9158 |
| year2026             |  -0.0725 |    0.0889 |   -0.8157 |  0.4147 | 0.9300 |

| term                 | estimate | std.error | statistic | p.value |     OR |
|:---------------------|---------:|----------:|----------:|--------:|-------:|
| (Intercept)          |  -1.1575 |    0.0931 |  -12.4376 |  0.0000 | 0.3143 |
| school_sectorPrivate |   0.9788 |    0.0829 |   11.8103 |  0.0000 | 2.6613 |
| boroughBrooklyn      |   0.4227 |    0.1039 |    4.0678 |  0.0000 | 1.5261 |
| boroughManhattan     |   0.2810 |    0.1142 |    2.4616 |  0.0138 | 1.3245 |
| boroughQueens        |   0.4142 |    0.1129 |    3.6680 |  0.0002 | 1.5131 |
| boroughStaten Island |  -0.2702 |    0.2072 |   -1.3037 |  0.1924 | 0.7632 |
| year2026             |  -0.2544 |    0.0681 |   -3.7359 |  0.0002 | 0.7754 |

Since we previously found that public and private school cafeterias were
inspected at different frequencies, we wanted to examine whether
inspection frequency could partially explain this difference. We
therefore conducted separate logistic regression analyses for cafeterias
that received exactly three or four inspections, adjusting for borough
and year within each group. Even when comparing cafeterias with the same
number of inspections, private school cafeterias still had significantly
higher odds of critical violations (OR = 3.02 for three inspections and
OR = 2.66 for four inspections).

Analyzed question: Co-occurrence Analysis of Critical Violations. I was
really interested in like “if a cafeteria has a mouse problem, would it
also be more likely to have cockroaches? Or no effect?”, so I did this
co-occurrence overlapping analysis.

![](Astrid_statistical_analysi_files/figure-gfm/unnamed-chunk-8-1.png)<!-- -->
Mice appear to co-occur frequently with several other critical
violations, especially flies and other pests (111), contamination
protection problems (104), and improper cold food temperatures (98).

Analyze Question: Group comparisons (by borough and school type) of
violation counts and types. Side-by-side bar charts
![](Astrid_statistical_analysi_files/figure-gfm/unnamed-chunk-9-1.png)<!-- -->
We found that private school cafeterias had higher percentages of
inspections with most types of critical violations across all five
boroughs, particularly those related to food temperature, contamination
protection, and food contact surface sanitation. And there are some
interesting exceptions, like mouse-related violations were more common
in public school cafeterias in the Bronx, while cockroach-related
violations were more common in public school cafeterias in Queens. We
also observed some borough-specific patterns, such as relatively
frequent wiping cloth storage violations in private schools on Staten
Island and missing food safety certificates in private schools in
Queens.
