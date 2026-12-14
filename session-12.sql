-- Q1
USE hrdb;

CREATE TABLE yearly_resales (
sale_year INT,
brand VARCHAR(50),
units_sold INT
);

INSERT INTO yearly_resales
(sale_year, brand, units_sold)
VALUES
(2019, 'Veltrix', 120),
(2019, 'Rovento', 150),
(2019, 'Zentora', 100),

(2020, 'Veltrix', 160),
(2020, 'Rovento', 180),
(2020, 'Zentora', 140),

(2021, 'Veltrix', 200),
(2021, 'Rovento', 220),
(2021, 'Zentora', 180),

(2022, 'Veltrix', 250),
(2022, 'Rovento', 280),
(2022, 'Zentora', 230),

(2023, 'Veltrix', 300),
(2023, 'Rovento', 320),
(2023, 'Zentora', 270),

(2024, 'Veltrix', 350),
(2024, 'Rovento', 380),
(2024, 'Zentora', 330),

(2025, 'Veltrix', 390),
(2025, 'Rovento', 400),
(2025, 'Zentora', 360);

WITH yearly_totals AS (
SELECT
sale_year,
SUM(units_sold) AS total_units
FROM yearly_resales
GROUP BY sale_year
)
SELECT
sale_year,
total_units
FROM yearly_totals
ORDER BY sale_year;

-- Q2
WITH yearly_totals AS (
SELECT
sale_year,
SUM(units_sold) AS total_units
FROM yearly_resales
GROUP BY sale_year
)
SELECT
cur.sale_year,
cur.total_units AS current_year_units,
prev.total_units AS previous_year_units,

ROUND(
((cur.total_units - prev.total_units)
/ prev.total_units) * 100, 1
) AS yoy_growth_pct

FROM yearly_totals cur
JOIN yearly_totals prev
ON cur.sale_year = prev.sale_year + 1

ORDER BY cur.sale_year;


-- Q3
WITH brand_totals AS (
SELECT
brand,
SUM(units_sold) AS total_units
FROM yearly_resales
GROUP BY brand
),

top_brand AS (
SELECT
brand,
total_units
FROM brand_totals
ORDER BY total_units DESC
LIMIT 1
)

SELECT
tb.brand,
tb.total_units,
ROUND(
(tb.total_units / bt.all_units) * 100,2
) AS market_share_pct

FROM top_brand tb
CROSS JOIN (
SELECT SUM(units_sold) AS all_units
FROM yearly_resales
) bt;

-- Q4
WITH RECURSIVE depreciation AS (
SELECT
0 AS age_years,
CAST(80000 AS DECIMAL(10,2)) AS value_inr
UNION ALL

SELECT
age_years + 1,
CAST(value_inr * 0.88 AS DECIMAL(10,2))
FROM depreciation
WHERE age_years < 6

)

SELECT
age_years,
value_inr
FROM depreciation
ORDER BY age_years;