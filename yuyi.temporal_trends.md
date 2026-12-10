Temporal Trends
================
Yuyi Lin
2026-12-04

## create month variable and public/private variable

``` r
inspection_df = 
  inspections |> 
  mutate(
    month = lubridate::floor_date(inspection_date, unit = "month"),
    school_sector = case_when(
      site_type == "FSE (Public School Cafeteria)" ~ "Public", 
      TRUE ~ "Private"))
```

## Inspections per month

- counts vary from 145 to 522 a month, with fewer inspections in late
  summer (also because november 2026 count data is not yet complete), so
  decided to use proportions
- **write knit::knitr later**

``` r
inspection_df |> 
  count(month, name = "n_inspections")
```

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

``` r
inspection_df |> 
  group_by(borough, month) |> 
  summarize(
    n_inspections = n(),
    n_critical = sum(has_critical),
    proportion_critical = n_critical / n_inspections) |>
  ungroup() |> 
  mutate(borough = forcats::fct_reorder(borough, proportion_critical)) |> 
  ggplot(aes(x = month, y = proportion_critical, color = borough)) +
  geom_point() + geom_line() + 
  labs(
    title = "Proportion of Inspections with Critical Violation by Borough",
    x = "Month", y = "Proportion with Critical Violation", 
    color = "Borough") 
```

    ## `summarise()` has regrouped
    ## the output.
    ## ℹ Summaries were computed
    ##   grouped by borough and
    ##   month.
    ## ℹ Output is grouped by
    ##   borough.
    ## ℹ Use `summarise(.groups =
    ##   "drop_last")` to silence
    ##   this message.
    ## ℹ Use `summarise(.by =
    ##   c(borough, month))` for
    ##   per-operation grouping
    ##   (`?dplyr::dplyr_by`)
    ##   instead.

<img src="yuyi.temporal_trends_files/figure-gfm/unnamed-chunk-3-1.png" alt="" width="90%" />

``` r
inspection_df |> 
  group_by(school_sector, month) |> 
  summarize(
    n_inspections = n(),
    n_critical = sum(has_critical),
    proportion_critical = n_critical / n_inspections) |>
  ungroup() |> 
  mutate(school_sector = forcats::fct_reorder(school_sector, proportion_critical)) |>
  ggplot(aes(x = month, y = proportion_critical, color = school_sector)) +
  geom_point() + geom_line() + 
  labs(
    title = "Proportion of Inspections with Critical Violation by School Sector",
    x = "Month", y = "Proportion with Critical Violation", 
    color = "School Sector") 
```

    ## `summarise()` has regrouped
    ## the output.
    ## ℹ Summaries were computed
    ##   grouped by school_sector
    ##   and month.
    ## ℹ Output is grouped by
    ##   school_sector.
    ## ℹ Use `summarise(.groups =
    ##   "drop_last")` to silence
    ##   this message.
    ## ℹ Use `summarise(.by =
    ##   c(school_sector, month))`
    ##   for per-operation grouping
    ##   (`?dplyr::dplyr_by`)
    ##   instead.

<img src="yuyi.temporal_trends_files/figure-gfm/unnamed-chunk-3-2.png" alt="" width="90%" />

## Proportion of Inspections with Critical Violation (2025 vs 2026)

- scratch this table out

``` r
inspection_df |> 
  mutate(year = lubridate::floor_date(inspection_date, unit = "year")) |> 
  group_by(borough, year) |> 
  summarize(
    n_inspections = n(),
    n_critical = sum(has_critical),
    proportion_critical = n_critical / n_inspections) |> 
  select(borough, year, proportion_critical) |> 
  pivot_wider(
    names_from = year,
    values_from = proportion_critical) |> 
  knitr::kable(digits = 3)
```

    ## `summarise()` has regrouped
    ## the output.
    ## ℹ Summaries were computed
    ##   grouped by borough and
    ##   year.
    ## ℹ Output is grouped by
    ##   borough.
    ## ℹ Use `summarise(.groups =
    ##   "drop_last")` to silence
    ##   this message.
    ## ℹ Use `summarise(.by =
    ##   c(borough, year))` for
    ##   per-operation grouping
    ##   (`?dplyr::dplyr_by`)
    ##   instead.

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

``` r
violations |> 
  drop_na(severity) |> 
  mutate(year = lubridate::floor_date(inspection_date, unit = "year")) |> 
  group_by(year, severity) |> 
  summarize(n = n()) |> 
  pivot_wider(
    names_from = severity, 
    values_from = n) |> 
  knitr::kable()
```

    ## `summarise()` has regrouped
    ## the output.
    ## ℹ Summaries were computed
    ##   grouped by year and
    ##   severity.
    ## ℹ Output is grouped by year.
    ## ℹ Use `summarise(.groups =
    ##   "drop_last")` to silence
    ##   this message.
    ## ℹ Use `summarise(.by =
    ##   c(year, severity))` for
    ##   per-operation grouping
    ##   (`?dplyr::dplyr_by`)
    ##   instead.

| year       |  AV |    C |  CH |  CP |    G |  NV |
|:-----------|----:|-----:|----:|----:|-----:|----:|
| 2025-01-01 | 184 | 1691 | 449 | 120 | 3582 |  14 |
| 2026-01-01 | 137 | 1227 | 406 | 141 | 3632 |   3 |

## severity by month

``` r
violations |> 
  filter(!is.na(severity)) |> 
  mutate(month = lubridate::floor_date(inspection_date, unit = "month")) |> 
  ggplot(aes(x = month, fill = severity)) + 
  geom_bar()
```

<img src="yuyi.temporal_trends_files/figure-gfm/unnamed-chunk-6-1.png" alt="" width="90%" />

## Did the most common critical violations become more or less common from 2025 to 2026?

- top 5 most common critical codes and plotted against month

``` r
critical_df =
  violations |> 
  filter(severity %in% c("C", "CH", "CP")) |> 
  count(violation_code, name = "n_citations") |> 
  filter(min_rank(desc(n_citations)) < 6)

code_year_df =
  violations |> 
  filter(violation_code %in% c("04L", "02G", "06C", "04N", "04A")) |> 
  mutate(year = lubridate::floor_date(inspection_date, unit = "year")) |> 
  count(year, violation_code, name = "n_citations")

inspections_year_df = 
  inspection_df |> 
  mutate(year = lubridate::floor_date(inspection_date, unit = "year")) |> 
  count(year, name = "n_inspections")

code_rate_year_df = 
  left_join(code_year_df, inspections_year_df, by = "year")

code_rate_year_df |> 
  mutate(proportion_cited = n_citations / n_inspections) |> 
  select(violation_code, year, proportion_cited) |> 
  pivot_wider(
    names_from = year,
    values_from = proportion_cited) |> 
  knitr::kable(digits = 3)
```

| violation_code | 2025-01-01 | 2026-01-01 |
|:---------------|-----------:|-----------:|
| 02G            |      0.061 |      0.059 |
| 04A            |      0.045 |      0.035 |
| 04L            |      0.147 |      0.106 |
| 04N            |      0.055 |      0.032 |
| 06C            |      0.062 |      0.058 |

``` r
code_month_df = 
  violations |> 
  filter(violation_code %in% c("04L", "02G", "06C", "04N", "04A")) |> 
  mutate(month = lubridate::floor_date(inspection_date, unit = "month")) |> 
  count(month, violation_code, name = "n_citations")

inspections_month_df = 
  inspection_df |> 
  count(month, name = "n_inspections")

code_rate_month_df = 
  left_join(code_month_df, inspections_month_df, by = "month")

code_rate_month_df |> 
  mutate(
    proportion_cited = n_citations / n_inspections,
    violation_code = fct_recode(
    violation_code,
    "Mice (04L)" = "04L",
    "Cold food too warm (02G)" = "02G",
    "Food not protected (06C)" = "06C",
    "Flies or pests (04N)" = "04N",
    "No food protection certificate (04A)" = "04A")) |> 
  ggplot(aes(x = month, y = proportion_cited, color = violation_code)) +
  geom_point() + geom_line() + 
  labs(
    title = "Proportion of Inspections by Violation Code",
    x = "Month", y = "Proportion of Inspections Citing Code", 
    color = "Violation") 
```

<img src="yuyi.temporal_trends_files/figure-gfm/unnamed-chunk-8-1.png" alt="" width="90%" />
