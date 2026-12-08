p8105_final_borough_school_comparison_hyder
================
Hyder Said
2026-11-28

## Overview

We analyzed 7,900 NYC school cafeteria inspections from January 2025
through November 25, 2026. We counted each inspection once and included
inspections with no cited violations in the denominator.

**What is a critical violation?** NYC DOHMH defines critical violations
as those most likely to contribute to foodborne illness. We counted an
inspection as having a critical violation if it included at least one
citation coded `C` (critical violation), `CH` (public health hazard), or
`CP` (serious pre-permit violation). [NYC DOHMH inspection data and data
dictionary](https://data.cityofnewyork.us/Health/DOHMH-School-Cafeteria-Inspections-2020-Present-/5ery-qagt)

The citywide chart shows each cafeteria permit category separately. For
the public–private comparison within each borough, we combined the three
private permit categories into one group.

## Critical violations by cafeteria permit type

![](borough_school_comparison_hyder_files/figure-gfm/citywide-comparison-1.png)<!-- -->

Across the three private permit categories, at least one critical
violation was cited in 51.6% of inspections (1,279 of 2,477), compared
with 27.5% of public school cafeteria inspections (1,490 of 5,423).
Across the private categories, the share ranged from 25.9% among
cafeterias with unspecified profit status to 56.7% among nonprofit
cafeterias.

## How many critical violations were cited per inspection?

![](borough_school_comparison_hyder_files/figure-gfm/critical-count-by-sector-1.png)<!-- -->

Inspectors cited two or more critical violations in 6.3% of public
cafeteria inspections and 21.4% of private cafeteria inspections.
Inspections with zero critical violations may still have had noncritical
citations.

## Public and private school cafeteria inspections within each borough

| Borough | Public | Private | Private − public (percentage points) |
|:---|:---|:---|:---|
| Bronx | 23.8% (254/1,065) | 39.2% (161/411) | +15.3 |
| Brooklyn | 28.9% (492/1,700) | 58.9% (632/1,073) | +30.0 |
| Manhattan | 31.1% (276/887) | 48.0% (273/569) | +16.9 |
| Queens | 28.8% (407/1,415) | 50.9% (172/338) | +22.1 |
| Staten Island | 17.1% (61/356) | 47.7% (41/86) | +30.5 |

Inspections with at least one critical violation, % (n/N).

![](borough_school_comparison_hyder_files/figure-gfm/borough-sector-plot-1.png)<!-- -->

In all five boroughs, critical violations were cited in a higher share
of private than public school cafeteria inspections. The gap ranged from
15.3 percentage points in the Bronx to 30.5 in Staten Island, with
Brooklyn close behind at 30.0. Staten Island had 86 private cafeteria
inspections, compared with 1,073 in Brooklyn. Because the analysis
counts inspection visits, cafeterias inspected more often contribute
more to these percentages.

## Public–private comparison after adjustment

![](borough_school_comparison_hyder_files/figure-gfm/public-private-regression-1.png)<!-- -->

After adjusting for borough and inspection year, the odds ratio for at
least one critical violation in private versus public cafeteria
inspections was 2.73 (95% CI 2.47 to 3.02). The confidence intervals do
not account for repeated inspections at the same cafeteria.

![](borough_school_comparison_hyder_files/figure-gfm/unnamed-chunk-1-1.png)<!-- -->

After adjustment for borough and year, private cafeteria inspections had
about 2.7 times the odds of citing at least one critical violation and
nearly four times the odds of citing two or more (OR 3.96, 95% CI
3.41-4.60). Both comparisons included all inspections, including those
with zero critical violations. Confidence intervals do not account for
repeat inspections at the same cafeteria.
