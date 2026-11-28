library(tidyverse)

# Clean the inspection records and keep the individual violation codes
violations =
  read_csv(
    "./DOHMH_School_Cafeteria_Inspections_(2020-Present)_20261127.csv",
    na = c("", "NA"),
    col_types = cols(
      `Record ID` = col_character(),
      InspectionDate = col_character()
    )
  ) |>
  rename(
    cafeteria_id = `Record ID`,
    inspection_date = InspectionDate,
    severity = Level,
    violation_code = Code
  ) |>
  janitor::clean_names() |>
  mutate(
    inspection_date = lubridate::mdy(inspection_date),
    is_critical = severity %in% c("C", "CH", "CP"),
    coordinates_in_range =
      !is.na(latitude) & !is.na(longitude) &
      between(latitude, 40.4, 41.0) &
      between(longitude, -74.3, -73.65)
  ) |>
  dplyr::filter(
    inspection_date >= as.Date("2025-01-01"),
    inspection_date <= as.Date("2026-11-25")
  )

# Combine rows from the same cafeteria and date so each inspection counts once
inspections =
  violations |>
  group_by(cafeteria_id, inspection_date) |>
  summarize(
    borough = first(borough),
    site_type = first(site_type),
    n_violations = sum(!is.na(violation_code)),
    has_critical = any(is_critical),
    .groups = "drop"
  )