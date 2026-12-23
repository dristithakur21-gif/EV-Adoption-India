# EV Adoption in India: State-wise Gap Analysis

## Project Overview

This project examines the geographical distribution of Electric Vehicle (EV) registrations and public charging infrastructure across Indian states and Union Territories.

Using Python, SQL and Power BI, the project explores differences in EV adoption, charging infrastructure distribution and the relationship between cumulative EV registrations and installed public charging stations.

The objective is to identify geographical disparities and highlight areas that may warrant further investigation from a policy and infrastructure-planning perspective.

## Objectives

- Analyse state-wise EV registration trends from 2019 to 2025.
- Identify states with the highest and lowest cumulative EV registrations.
- Examine year-on-year changes in EV registrations.
- Compare EV registrations with public charging infrastructure.
- Calculate EV registrations per installed charging station.
- Classify states using an exploratory infrastructure-pressure indicator.
- Develop an interactive Power BI dashboard.

## Tools and Technologies

- **Python:** Data cleaning, transformation and exploratory data analysis.
- **Pandas and NumPy:** Data manipulation and calculations.
- **Matplotlib:** Data visualisation.
- **SQL (SQLite):** Database management and analytical queries.
- **SQLAlchemy:** Python–SQLite integration.
- **Power BI:** Dashboard development and data visualisation.

## Data Sources

### 1. EV Registration Data
Source: VAHAN Public Dashboard, Ministry of Road Transport and Highways.

- Coverage: Indian states and Union Territories.
- Period: 2019–2025.
- Fuel category and EV type: As selected in the VAHAN report extraction.

### 2. Charging Infrastructure Data
Source: Ministry of Heavy Industries, Government of India.

- State/UT-wise installed public EV charging stations.
- Reference date: 29 July 2026.

## Methodology

1. Imported and inspected the VAHAN registration dataset.
2. Cleaned geographical identifiers and transformed annual data into a state-year panel.
3. Performed exploratory analysis of annual registrations, state shares and growth.
4. Stored the prepared registration data in an SQLite database.
5. Imported state-wise charging infrastructure data.
6. Merged registration and charging datasets using state identifiers.
7. Calculated EV registrations per charging station.
8. Developed an exploratory infrastructure-pressure classification.
9. Created a Power BI dashboard to communicate the findings.

## Power BI Dashboard

![EV Adoption India Dashboard](04_Visual_Outputs/ev_adoption_dashboard.png)

## Key Analytical Findings

- Uttar Pradesh recorded the highest cumulative EV registrations in the dataset.
- Uttar Pradesh remained the leading state by annual registrations throughout 2019–2025.
- EV registrations increased sharply between 2021 and 2023.
- Tripura, Assam and Bihar recorded the highest EV-registration-to-charging-station ratios.
- Eight of the 36 geographical units fell into the project's high-pressure category.

## Infrastructure Pressure Indicator

The project calculates:

**EVs per Charging Station = Cumulative EV Registrations / Installed Charging Stations**

An exploratory classification was developed:

| Category | Ratio |
|---|---:|
| High Pressure | Above 150 |
| Moderate Pressure | 50–150 |
| Low Pressure | Below 50 |

These thresholds are project-defined analytical assumptions and are not official government standards.

## Important Limitations

- EV registrations cover 2019–2025, while charging infrastructure counts refer to 29 July 2026.
- The completeness of the 2025 registration data requires verification.
- The ratio does not measure actual station utilisation, charging capacity or geographical accessibility.
- State-level totals can conceal significant differences within states.
- Low EV registrations do not necessarily imply inadequate infrastructure.

Therefore, the infrastructure-pressure indicator should be interpreted as a comparative screening measure rather than a definitive assessment of charging infrastructure adequacy.

## Project Structure

```text
EV-Adoption-India/
│
├── 01_Data/
│   ├── VAHAN/
│   ├── Charging_Infrastructure/
│   └── State_Reference/
│
├── 02_Analysis/
│   └── EV_Adoption_Exploration.ipynb
│
├── 03_Research/
├── 04_Visual_Outputs/
├── 05_Dashboard/
│   ├── ev_infrastructure_dashboard_data.csv
│   └── EV_Adoption_India_Dashboard.pbix
│
├── 06
