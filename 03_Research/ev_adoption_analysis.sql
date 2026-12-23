-- 1. Top 10 states by cumulative EV registrations (2019–2025)

SELECT
    State,
    SUM(EV_Registrations) AS Total_EV_Registrations
FROM ev_registrations
GROUP BY State
ORDER BY Total_EV_Registrations DESC
LIMIT 10;
-- 2. Annual EV registrations across India

SELECT
    Year,
    SUM(EV_Registrations) AS Total_EV_Registrations
FROM ev_registrations
GROUP BY Year
ORDER BY Year;
-- 3. Year-on-year growth in EV registrations

WITH annual_totals AS (
    SELECT
        Year,
        SUM(EV_Registrations) AS Total_EV_Registrations
    FROM ev_registrations
    GROUP BY Year
)

SELECT
    Year,
    Total_EV_Registrations,
    ROUND(
        (Total_EV_Registrations - LAG(Total_EV_Registrations)
        OVER (ORDER BY Year)) * 100.0
        / LAG(Total_EV_Registrations) OVER (ORDER BY Year),
        2
    ) AS YoY_Growth_Percent
FROM annual_totals
ORDER BY Year;
-- 4. States with the highest EV registrations per public charging station

SELECT
    State,
    Total_EV_Registrations,
    Charging_Stations,
    ROUND(EVs_per_Charging_Station, 2) AS EVs_per_Charging_Station
FROM ev_infrastructure_gap
ORDER BY EVs_per_Charging_Station DESC
LIMIT 10;
-- 5. Distribution of states by infrastructure pressure

SELECT
    Infrastructure_Pressure,
    COUNT(*) AS Number_of_States
FROM ev_infrastructure_gap
GROUP BY Infrastructure_Pressure
ORDER BY Number_of_States DESC;
