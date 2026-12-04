Lin_statistical_analysis
================
2026-12-02

I counted citations by violation code and ranked the ten most frequently
cited codes. Because a single inspection can result in multiple
citations, the figure shows citation counts. The accompanying table
provides the recorded description for each code.

## Top 10 Critical Violation Codes

![](Lin_statistical_analysis_files/figure-gfm/unnamed-chunk-1-1.png)<!-- -->

## Descriptions cited critical violation codes

| Violation code | Description |
|:---|:---|
| 04L | Evidence of mice or live mice in establishment’s food or non-food areas. |
| 02G | Cold TCS food item held above 41 °F; smoked or processed fish held above 38 °F; intact raw eggs held above 45 °F; or reduced oxygen packaged (ROP) TCS foods held above required temperatures except during active necessary preparation. |
| 06C | Food, supplies, or equipment not protected from potential source of contamination during storage, preparation, transportation, display, service or from customer’s refillable, reusable container. Condiments not in single-service containers or dispensed directly by the vendor. |
| 04N | Filth flies or food/refuse/sewage associated with (FRSA) flies or other nuisance pests in establishment’s food and/or non-food areas. FRSA flies include house flies, blow flies, bottle flies, flesh flies, drain flies, Phorid flies and fruit flies. |
| 04A | Food Protection Certificate (FPC) not held by manager or supervisor of food operations. |
| 02B | Hot TCS food item not held at or above 140 °F. |
| 04M | Live roaches in facility’s food or non-food area. |
| 06D | Food contact surface not properly washed, rinsed and sanitized after each use and following any activity when contamination may have occurred. |
| 05D | No hand washing facility in or adjacent to toilet room or within 25 feet of a food preparation, food service or ware washing area. Hand washing facility not accessible, obstructed or used for non-hand washing purposes. No hot and cold running water or water at inadequate pressure. No soap or acceptable hand-drying device. |
| 06F | Wiping cloths not stored clean and dry, or in a sanitizing solution, between uses. |

Evidence of mice or the presence of live mice (04L) was the most
frequently cited critical violation, with 1,006 citations. It was cited
more than twice as often as either cold food held above required
temperatures (02G, 476 citations) or inadequate protection of food,
supplies, or equipment from contamination (06C, 476 citations).

Other frequently cited violations involved flies or other nuisance pests
(04N), live cockroaches (04M), and hot food held below the required
temperature (02B). Together, these findings show that pest activity and
improper holding temperatures appeared repeatedly among the most
frequently cited critical violations. Since a cafeteria can be inspected
and cited more than once, the counts describe how often violations were
recorded during the study period.

ANOVA Test: does the mean number of violations per inspection, averaged
first within each cafeteria, differ across the five boroughs?

| Borough       | Cafeterias | Mean violations |   SD |
|:--------------|-----------:|----------------:|-----:|
| Bronx         |        449 |            1.12 | 0.88 |
| Brooklyn      |        786 |            1.73 | 1.28 |
| Manhattan     |        399 |            1.51 | 0.91 |
| Queens        |        504 |            1.41 | 1.18 |
| Staten Island |        136 |            1.13 | 0.99 |

Welch ANOVA for mean violation counts across NYC boroughs

| Test                | F statistic | Numerator df | Denominator df | p-value |
|:--------------------|:------------|-------------:|:---------------|:--------|
| Welch one-way ANOVA | 28.83       |            4 | 718.07         | \<0.001 |

The highest observed mean was in **Brooklyn** (1.73 violations per
inspection), and the lowest was in **Bronx** (1.12 violations per
inspection). Welch’s ANOVA yielded an F statistic of 28.83, with 4 and
718.07 degrees of freedom (*p* \< 0.001). The test provided evidence
that mean violation counts differed across boroughs. Because this
comparison pooled public and private cafeterias, differences in the mix
of permit types may partly explain the observed borough differences.
