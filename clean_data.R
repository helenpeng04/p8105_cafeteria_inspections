library(tidyverse)

clean_cafeteria_data = function(
    csv_path = "./DOHMH_School_Cafeteria_Inspections_(2020-Present)_20261127.csv",
    start_date = "2025-01-01",
    end_date = "2026-11-25"
) {
  # Keep individual violation codes for the citation analysis
  violations =
    read_csv(
      csv_path,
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
    filter(
      inspection_date >= as.Date(start_date),
      inspection_date <= as.Date(end_date)
    )
  
  # Group by cafeteria and date so each inspection counts once
  inspections =
    violations |>
    group_by(cafeteria_id, inspection_date) |>
    summarize(
      borough = first(borough),
      site_type = first(site_type),
      latitude = first(latitude),
      longitude = first(longitude),
      n_violations = sum(!is.na(violation_code)),
      has_critical = any(is_critical),
      .groups = "drop"
    )
  
  list(violations = violations, inspections = inspections)
}