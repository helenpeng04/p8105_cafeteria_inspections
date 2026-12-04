Temporal Trends
================
Yuyi Lin
2026-12-04

## create month variable and public/private variable

- check true ~ private

``` r
Inspection_df = 
  inspections |> 
  mutate(
    month = lubridate::floor_date(inspection_date, unit = "month"),
    school_sector = case_when(
    site_type == "FSE (Public School Cafeteria)" ~ "Public", 
    TRUE ~ "Private"))
```

## count inspections per month + proportion of inspections with critical violations by borough and by school type

``` r
Inspection_df |> 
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

``` r
Inspection_df |> 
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

    ## `summarise()` has regrouped the output.
    ## ℹ Summaries were computed grouped by borough and month.
    ## ℹ Output is grouped by borough.
    ## ℹ Use `summarise(.groups = "drop_last")` to silence this message.
    ## ℹ Use `summarise(.by = c(borough, month))` for per-operation grouping
    ##   (`?dplyr::dplyr_by`) instead.

<img src="yuyi.temporal_trends_files/figure-gfm/unnamed-chunk-2-1.png" alt="" width="90%" />

``` r
Inspection_df |> 
  group_by(school_sector, month) |> 
  summarize(
    n_inspections = n(),
    n_critical = sum(has_critical),
    proportion_critical = n_critical / n_inspections) |>
  ungroup() |> 
  mutate(borough = forcats::fct_reorder(school_sector, proportion_critical)) |>
  ggplot(aes(x = month, y = proportion_critical, color = school_sector)) +
  geom_point() + geom_line() + 
  labs(
    title = "Proportion of Inspections with Critical Violation by School Sector",
    x = "Month", y = "Proportion with Critical Violation", 
    color = "School Sector") 
```

    ## `summarise()` has regrouped the output.
    ## ℹ Summaries were computed grouped by school_sector and month.
    ## ℹ Output is grouped by school_sector.
    ## ℹ Use `summarise(.groups = "drop_last")` to silence this message.
    ## ℹ Use `summarise(.by = c(school_sector, month))` for per-operation grouping
    ##   (`?dplyr::dplyr_by`) instead.

<img src="yuyi.temporal_trends_files/figure-gfm/unnamed-chunk-2-2.png" alt="" width="90%" />

## proportion of critical status / n inspections in 2025 vs 2026

``` r
Inspection_df |> 
  mutate(year = lubridate::year(inspection_date)) |> 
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

    ## `summarise()` has regrouped the output.
    ## ℹ Summaries were computed grouped by borough and year.
    ## ℹ Output is grouped by borough.
    ## ℹ Use `summarise(.groups = "drop_last")` to silence this message.
    ## ℹ Use `summarise(.by = c(borough, year))` for per-operation grouping
    ##   (`?dplyr::dplyr_by`) instead.

| borough       |  2025 |  2026 |
|:--------------|------:|------:|
| Bronx         | 0.277 | 0.285 |
| Brooklyn      | 0.438 | 0.370 |
| Manhattan     | 0.381 | 0.373 |
| Queens        | 0.344 | 0.316 |
| Staten Island | 0.310 | 0.173 |

## severity over time

``` r
violations |> 
  filter(!is.na(severity)) |> 
  mutate(year = lubridate::year(inspection_date)) |> 
  group_by(year, severity) |> 
  summarize(n = n()) |> 
  pivot_wider(
    names_from = severity, 
    values_from = n)
```

    ## `summarise()` has regrouped the output.
    ## ℹ Summaries were computed grouped by year and severity.
    ## ℹ Output is grouped by year.
    ## ℹ Use `summarise(.groups = "drop_last")` to silence this message.
    ## ℹ Use `summarise(.by = c(year, severity))` for per-operation grouping
    ##   (`?dplyr::dplyr_by`) instead.

    ## # A tibble: 2 × 7
    ## # Groups:   year [2]
    ##    year    AV     C    CH    CP     G    NV
    ##   <dbl> <int> <int> <int> <int> <int> <int>
    ## 1  2025   184  1691   449   120  3582    14
    ## 2  2026   137  1227   406   141  3632     3

``` r
violations |> 
  filter(!is.na(severity)) |> 
  mutate(month = lubridate::floor_date(inspection_date, unit = "month")) |> 
  ggplot(aes(x = month, fill = severity)) + 
  geom_bar()
```

<img src="yuyi.temporal_trends_files/figure-gfm/unnamed-chunk-4-1.png" alt="" width="90%" />
