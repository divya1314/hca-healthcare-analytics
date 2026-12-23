# HOSPITAL PATIENT EXPERIENCE & QUALITY ANALYSIS

A healthcare data analytics project focused on exploring patient
experience, hospital quality measures, and overall hospital ratings
using **MySQL** and **Microsoft Power BI**.

------------------------------------------------------------------------

## Project Details

  Field                       Details
  --------------------------- ------------------------------------------------
  **Project Name**            HOSPITAL PATIENT EXPERIENCE & QUALITY ANALYSIS
  **Student Name**            Divya Dharshini J
  **Student Code**            AF05360499
  **Training Organization**   Anudip Foundation
  **Course**                  Data Business Analyst with AI
  **Project Type**            Data Analytics
  **Reporting Period**        January 1, 2025 -- December 31, 2025

------------------------------------------------------------------------

## 1. Project Overview

Hospitals generate data that can help them understand patient feedback
and evaluate different aspects of healthcare quality. However, this
information may be distributed across multiple datasets, making it
difficult to analyse in one place.

This project brings together patient experience information and
hospital-level information to create an interactive Power BI report. It
explores patient survey ratings, survey participation, hospital quality
measures, and overall hospital ratings.

The report is designed to help users explore performance patterns,
identify areas that may require further investigation, and understand
differences across states, hospital types, and ownership categories.

> **Project scope note:** The source datasets are CMS datasets covering
> hospitals broadly. The HCA Healthcare-specific hospital roster and
> final HCA-only reporting population must be validated before
> interpreting the report as an analysis exclusively of HCA-owned
> facilities.

------------------------------------------------------------------------

## 2. Business Problem

Patients consider several factors when evaluating hospitals, including
their experience with care, service quality, and overall hospital
performance. Reviewing these factors across large datasets can be
challenging when the information is stored separately.

The project addresses this challenge by combining relevant hospital and
patient experience information into an interactive analytical report.

### Core Business Question

**Which hospitals are performing below their peers in patient
experience, which service areas are causing the biggest gaps, and where
should hospital management focus improvement efforts?**

------------------------------------------------------------------------

## 3. Project Objectives

-   Analyse patient experience ratings across survey questions.
-   Examine survey answer percentages and response rates.
-   Explore mortality, patient safety, and readmission quality measures.
-   Compare overall hospital ratings by state, hospital type, and
    ownership.
-   Highlight patterns and areas that may require further investigation.
-   Present key findings through interactive Power BI dashboards.

------------------------------------------------------------------------

## 4. Data Sources

The project uses two primary datasets from the **Centers for Medicare &
Medicaid Services (CMS)**.

  -----------------------------------------------------------------------
  Dataset                 Description             Example information
  ----------------------- ----------------------- -----------------------
  **HCAHPS Patient        Hospital survey data    Survey questions,
  Experience**            describing patients'    patient star ratings,
                          experiences of care.    answer percentages,
                                                  completed surveys, and
                                                  response rates.

  **Hospital General      Hospital-level          Facility ID, hospital
  Information**           information and quality name, location,
                          measure summaries.      hospital type,
                                                  ownership, overall
                                                  rating, and quality
                                                  measure counts.
  -----------------------------------------------------------------------

### Reporting Period

The analysis is based on the available reporting-period data from
**January 1, 2025, through December 31, 2025**.

### Data Population

The initial source imports included approximately 50,000 HCAHPS records
and 2,910 hospital general information records. These are initial
imported source counts, not confirmed final HCA-only counts. The final
reporting population should be validated against an authoritative HCA
Healthcare facility roster before making HCA-specific claims.

------------------------------------------------------------------------

## 5. Tools & Technologies

  -----------------------------------------------------------------------
  Tool / Technology                   Purpose
  ----------------------------------- -----------------------------------
  **MySQL**                           Imported and stored the source
                                      datasets.

  **Microsoft Power BI**              Built interactive dashboards and
                                      visual reports.

  **Power Query**                     Cleaned, transformed, and prepared
                                      the data.

  **DAX**                             Created calculated measures and KPI
                                      values.

  **CSV**                             Used as the source data file
                                      format.
  -----------------------------------------------------------------------

------------------------------------------------------------------------

## 6. Project Workflow

The project followed this data analytics workflow:

1.  **Data Collection** -- Obtained the CMS HCAHPS and Hospital General
    Information datasets.
2.  **Data Import** -- Imported the raw CSV datasets into the MySQL
    database.
3.  **Power BI Connection** -- Connected Power BI to the MySQL database.
4.  **Data Cleaning** -- Used Power Query to clean columns, standardize
    data types, and handle unavailable values.
5.  **Data Modelling** -- Created a relationship between the two tables
    using `Facility ID`.
6.  **DAX Calculations** -- Created measures for hospital counts,
    ratings, survey metrics, and quality measures.
7.  **Dashboard Development** -- Designed interactive report pages to
    present the analysis.
8.  **Insight Generation** -- Reviewed the visual results and summarized
    key findings.

### Data Model

The Power BI model uses two main tables:

-   `Hospital_Info`
-   `HCAHPS_Data`

The tables are connected using **Facility ID**, with `Hospital_Info` on
the one side and `HCAHPS_Data` on the many side of a one-to-many
relationship.

------------------------------------------------------------------------

## 7. Data Cleaning & Transformation

Data preparation was performed in Power Query before building the
report.

Key activities included:

-   Trimmed and cleaned text fields.
-   Standardized column data types.
-   Kept `Facility ID` as text to preserve identifiers and leading
    zeros.
-   Converted valid hospital ratings and measure counts into numeric
    data types.
-   Handled values such as `Not Available` and `Not Applicable` where
    numeric values were expected.
-   Replaced invalid numeric conversions with null values where
    appropriate.
-   Converted survey dates into date data types.
-   Reviewed duplicated or repeated answer-description values in the
    HCAHPS data.

Unavailable or suppressed values were not treated as actual zero
ratings.

------------------------------------------------------------------------

## 8. Key DAX Measures

The report includes measures to calculate hospital counts, ratings,
survey activity, and quality measure totals.

Examples include:

### Total Hospitals

``` dax
Total Hospitals =
DISTINCTCOUNT('Hospital_Info'[Facility ID])
```

### Average Hospital Rating

``` dax
Average Hospital Rating =
AVERAGE('Hospital_Info'[Hospital overall rating])
```

### Hospitals with Available Ratings

``` dax
Hospitals with Available Ratings =
CALCULATE(
    DISTINCTCOUNT('Hospital_Info'[Facility ID]),
    NOT ISBLANK('Hospital_Info'[Hospital overall rating])
)
```

### Total Completed Surveys

``` dax
Total Completed Surveys =
SUM('HCAHPS_Data'[Completed Surveys])
```

### Average Patient Star Rating

``` dax
Average Patient Star Rating =
AVERAGE('HCAHPS_Data'[Patient Survey Star Rating])
```

Additional measures were created for survey response rate, mortality,
patient safety, readmission, and Better / No Different / Worse
percentages.

------------------------------------------------------------------------

## 9. Power BI Dashboard Pages

The report contains five pages.

### Page 1 -- Home

Provides an introduction to the project and navigation to the analytical
sections.

### Page 2 -- Patient Experience Analysis

Explores patient survey results and participation.

**Key elements:** - Average Patient Star Rating - Average Answer
Percentage - Average Survey Response Rate - Total Completed Surveys -
Patient ratings by survey question - Patient experience by hospital type
and state - Top 10 hospitals by survey response rate

### Page 3 -- Hospital Quality & Performance

Explores hospital quality measures across mortality, patient safety,
readmission, and timely and effective care.

**Key elements:** - Total hospitals and quality measure KPIs - Mortality
performance by hospital - Patient safety performance by hospital -
Readmission performance by hospital - Timely and Effective Care measure
counts by hospital type

The Better, No Different, and Worse categories are displayed for the
applicable mortality, safety, and readmission measures. The Timely &
Effective Care visual presents measure counts, not Better/Worse
performance.

### Page 4 -- Hospital Benchmark Analysis

Compares overall hospital ratings across locations and hospital
categories.

**Key elements:** - Total hospitals - Average hospital rating -
Hospitals with available ratings - Hospitals without available ratings -
Hospital rating by state - Hospital rating distribution - Average rating
by hospital type - Average rating by ownership

### Page 5 -- Overall Insights & Findings

Consolidates the main findings from the three analytical pages into a
summary view. It is intended to help users understand the report's key
observations without reviewing every chart individually.

------------------------------------------------------------------------

## 10. Key Findings

The following are observations from the dashboard results.
Hospital-specific findings from Top 10 visuals refer only to the
displayed Top 10 results.

### Patient Experience

-   Restfulness of Environment recorded the lowest average patient star
    rating at **2.51**.
-   Alaska recorded an average patient star rating of **3.70** in the
    state comparison.
-   Acute Care -- Department of Defense recorded an average rating of
    **4.55** among the displayed hospital types.
-   Natividad Medical Center recorded a **55% survey response rate** in
    the displayed hospital results.

### Hospital Quality & Performance

-   In the displayed Top 10 mortality results, St. Francis Medical
    Center had **3 Worse** and **1 Better** measures.
-   In the displayed patient safety results, St. Luke's Hospital had
    **10 Better** and **0 Worse** measures.
-   In the displayed Top 10 readmission results, Memorial Medical Center
    had **7 Worse** and **2 Better** measures.
-   Acute Care Hospitals had the highest total count of Timely &
    Effective Care measures in the displayed comparison.

### Hospital Benchmark Analysis

-   Utah recorded an average hospital rating of **4.24** in the state
    comparison.
-   Overall hospital rating **3** was the most common rating in the
    distribution.
-   Acute Care Hospitals recorded an average rating of **3.36**.
-   Government -- Local hospitals recorded an average rating of
    **4.33**.

------------------------------------------------------------------------

## 11. Interactive Features

The analytical pages include slicers that allow users to explore the
report by:

-   **State**
-   **County/Parish**
-   **Hospital Type**

Selecting a slicer value filters the relevant KPIs and visuals, allowing
users to examine the results from different geographical and
hospital-category perspectives.

------------------------------------------------------------------------

## 12. Business Recommendations

Based on the available dashboard observations, the following areas may
be considered for further investigation:

-   Review patient experience topics with comparatively lower ratings.
-   Investigate quality measures reported as Worse to understand
    potential improvement opportunities.
-   Review survey participation levels when interpreting patient
    feedback.
-   Compare hospitals within clearly defined and validated peer groups.
-   Validate hospital ownership and facility inclusion before making
    organization-specific conclusions.
-   Use additional reporting periods to assess whether observed patterns
    persist over time.

These recommendations are intended as areas for investigation; the
dashboard alone does not establish the causes of hospital performance
differences.

------------------------------------------------------------------------

## 13. Project Limitations

-   The analysis uses the available 2025 reporting-period data and does
    not establish year-over-year trends.
-   Some hospital ratings or measure values may be unavailable or
    suppressed in the source datasets.
-   Survey response rates and completed survey counts vary across
    hospitals.
-   A validated peer-group definition is required before making
    definitive below-peer comparisons.
-   The HCA Healthcare facility roster and final HCA-only population
    require verification before describing all results as HCA-specific.
-   Observed differences do not, by themselves, establish the reasons
    behind hospital performance.

------------------------------------------------------------------------

## 14. Project Outcome

This project demonstrates an end-to-end data analytics workflow, from
importing and preparing structured datasets to modelling data, creating
DAX measures, and developing interactive Power BI dashboards.

It provides a consolidated view of patient experience, hospital quality
measures, and overall hospital ratings. The report can support further
exploration of performance patterns and potential areas for quality
improvement.

------------------------------------------------------------------------

## 15. Repository Structure

``` text
hospital-patient-experience-analysis/
│
├── README.md
├── data/
│   └── (Add source data files if permitted)
├── sql/
│   └── (Add MySQL import scripts and queries)
├── powerbi/
│   └── (Add the Power BI .pbix file)
├── documentation/
│   └── (Add project documentation)
└── screenshots/
    └── (Add dashboard screenshots)
```
## Dashboard Screenshots
## Home <img width="1366" height="720" alt="Home" src="https://github.com/user-attachments/assets/e7518a68-4cd3-408a-af99-64a5466155d0" />
## Hospital Benchmark Analysis <img width="1366" height="720" alt="Hospital Benchmark Analysis" src="https://github.com/user-attachments/assets/fbe78728-80a4-4c8e-b8b9-522e7f1869be" />
## Hospital Quality & Performance  <img width="1366" height="720" alt="Hospital Quality   Performance" src="https://github.com/user-attachments/assets/6cea1ca6-f0b0-4c92-89ef-791458a67a21" />
## Overall Insights & Findings <img width="1366" height="720" alt="Overall Insights   Findings" src="https://github.com/user-attachments/assets/a6757d5c-93ed-4974-9610-874068f21f7c" />
## Patient Experience Analysis <img width="1366" height="720" alt="Patient Experience Analysis" src="https://github.com/user-attachments/assets/1d75ce7c-1b63-46aa-bc48-e91e89357f5d" />








------------------------------------------------------------------------

## 16. Author

**Divya Dharshini J**\
Student Code: `AF05360499`\
Training Organization: **Anudip Foundation**\
Course: **Data Business Analyst with AI**

------------------------------------------------------------------------

## Acknowledgement

I would like to thank **Anudip Foundation** for the training and
learning opportunity to work on this data analytics project.

------------------------------------------------------------------------

*Developed as part of the Data Business Analyst with AI course.*
