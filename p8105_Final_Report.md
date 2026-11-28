Final_Report
================
Hyder Said, Helen Peng, Astrid Xu, Lin Cao, and Yuyi Lin
2026-11-28

**Team Members (Uni \#):**

- Helen Peng (hwp2110)
- Astrid Xu (xx2519)
- Hyder Said (hs3653)
- Lin Cao (lc4152)
- Yuyi Lin (ysl2122)

**Project Title:** Food Safety Violations in NYC Public School
Cafeterias

## Motivation

Students and families rely on school cafeterias for breakfast and lunch,
but they rarely see how that food is stored, handled, or prepared. Food
safety inspections can identify problems such as unsafe holding
temperatures, inadequate handwashing facilities, or signs of pests
before they lead to illness. Knowing which violations are most common
can help schools identify where to focus their food safety efforts. We
will use 2025-2026 NYC public school cafeteria inspection records to
examine which critical violations were cited most often and how the
proportion of inspections with at least one critical violation varied
across boroughs.

## Related work

The NYC restaurant inspection example from P8105 gave us a starting
point for comparing inspection results across boroughs. The subway
exercise in Homework 2 raised a similar question about what to count.
Several entrance records could belong to one subway station, just as
several citations could come from one cafeteria inspection. The Citi
Bike exercise in Homework 3 gave us a model for using tables and figures
to compare groups and show how results changed over time.

## Initial questions

We started with two questions. Which critical violations were cited most
often in public school cafeterias, and how did the share of inspections
with a critical violation vary across boroughs? We also wanted to map
where cafeterias were inspected and see how inspection results changed
over time. When we saw that the data included three private cafeteria
permit categories, we added a citywide comparison by permit type and
asked whether the public–private difference also appeared within each
borough.

## Data

We downloaded the November 27, 2026 export of the School Cafeteria
Inspections dataset from NYC Open Data. The NYC Department of Health and
Mental Hygiene (DOHMH) maintains the dataset. We included records from
January 2025 through November 25, 2026, the latest inspection date in
the export. [NYC Open Data and DOHMH data
dictionary](https://data.cityofnewyork.us/Health/DOHMH-School-Cafeteria-Inspections-2020-Present-/5ery-qagt)

### Data cleaning

We standardized the column names, converted the inspection dates from
text to dates, and kept records within the study period. That left
14,214 rows. A visit can appear on several rows if the inspector cites
multiple violations. We kept the individual citation codes so we could
see which violations were cited most often.

To calculate the percentage of visits with a critical violation, we
grouped records by cafeteria ID and inspection date. This gave us 7,900
inspections. Following the DOHMH data dictionary, we flagged an
inspection if it had at least one citation coded `C` (critical
violation), `CH` (public health hazard), or `CP` (serious pre-permit
violation). We included visits with no cited violations in the
denominator.

### Data validation

Within the study period, every record had a cafeteria ID, borough, and
permit type. Every cited violation had a recognized DOHMH severity code,
and we found no exact duplicate rows. When an inspection appeared on
multiple rows, the borough and permit type agreed across those rows.
\*\*\*

## Exploratory analysis

------------------------------------------------------------------------

## Additional analysis

------------------------------------------------------------------------

## Discussion

------------------------------------------------------------------------
