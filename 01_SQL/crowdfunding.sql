-- =====================================================================
-- Kickstarter Crowdfunding Analysis – PostgreSQL
-- Tables: project, category, creator, location
--   project.category_id -> category.id
--   project.creator_id  -> creator.id
--   project.location_id -> location.id
-- Money columns: usd_pledged is already in USD, goal is in the project's own currency
-- =====================================================================

-- ---------------------------------------------------------------------
-- 1. Projects by outcome (state)
-- ---------------------------------------------------------------------
SELECT state         AS outcome,
       COUNT(*)      AS no_of_projects
FROM project
GROUP BY state
ORDER BY no_of_projects DESC;

-- ---------------------------------------------------------------------
-- 2. Projects by country
-- ---------------------------------------------------------------------
SELECT country       AS location,
       COUNT(*)      AS no_of_projects
FROM project
GROUP BY country
ORDER BY no_of_projects DESC;

-- ---------------------------------------------------------------------
-- 3. Projects by category
-- ---------------------------------------------------------------------
SELECT c.name        AS category,
       COUNT(*)      AS no_of_projects
FROM project p
LEFT JOIN category c ON c.id = p.category_id
GROUP BY c.name
ORDER BY no_of_projects DESC;

-- ---------------------------------------------------------------------
-- 4. Projects by year, quarter and month
-- ---------------------------------------------------------------------
SELECT EXTRACT(YEAR    FROM created_date) AS year,
       EXTRACT(QUARTER FROM created_date) AS quarter,
       EXTRACT(MONTH   FROM created_date) AS month,
       COUNT(*)                           AS no_of_projects
FROM project
GROUP BY 1, 2, 3
ORDER BY 1, 2, 3;

-- ---------------------------------------------------------------------
-- 5. Amount raised and backers for successful projects
-- ---------------------------------------------------------------------
SELECT COUNT(*)            AS successful_projects,
       SUM(usd_pledged)    AS amount_raised_usd,
       SUM(backers_count)  AS no_of_backers,
       ROUND(AVG(successfull_date - created_date), 2) AS avg_days_to_success
FROM project
WHERE state = 'successful';

-- ---------------------------------------------------------------------
-- 6. Top 10 successful projects by backers
-- ---------------------------------------------------------------------
SELECT id, name, backers_count, usd_pledged
FROM project
WHERE state = 'successful'
ORDER BY backers_count DESC
LIMIT 10;

-- ---------------------------------------------------------------------
-- 7. Top 10 successful projects by amount raised
-- ---------------------------------------------------------------------
SELECT id, name, usd_pledged, backers_count
FROM project
WHERE state = 'successful'
ORDER BY usd_pledged DESC
LIMIT 10;

-- ---------------------------------------------------------------------
-- 8. Overall success rate
-- ---------------------------------------------------------------------
SELECT ROUND(100.0 * COUNT(*) FILTER (WHERE state = 'successful') / COUNT(*), 2) AS success_percentage
FROM project;

-- ---------------------------------------------------------------------
-- 9. Success rate by category (categories with at least 500 projects)
-- ---------------------------------------------------------------------
SELECT c.name                                                          AS category,
       COUNT(*)                                                        AS total_projects,
       COUNT(*) FILTER (WHERE p.state = 'successful')                  AS successful_projects,
       ROUND(100.0 * COUNT(*) FILTER (WHERE p.state = 'successful') / COUNT(*), 2) AS success_percentage
FROM project p
LEFT JOIN category c ON c.id = p.category_id
GROUP BY c.name
HAVING COUNT(*) >= 500
ORDER BY success_percentage DESC;

-- ---------------------------------------------------------------------
-- 10. Success rate by year and month
-- ---------------------------------------------------------------------
SELECT EXTRACT(YEAR FROM created_date)                                 AS year,
       TRIM(TO_CHAR(created_date, 'Month'))                            AS month,
       COUNT(*)                                                        AS total_projects,
       COUNT(*) FILTER (WHERE state = 'successful')                    AS successful_projects,
       ROUND(100.0 * COUNT(*) FILTER (WHERE state = 'successful') / COUNT(*), 2) AS success_percentage
FROM project
GROUP BY 1, 2, EXTRACT(MONTH FROM created_date)
ORDER BY 1, EXTRACT(MONTH FROM created_date);

-- ---------------------------------------------------------------------
-- 11. Success rate by goal range
--     (goal is in each project's own currency, about 76% of projects are in USD)
-- ---------------------------------------------------------------------
SELECT CASE
           WHEN goal < 1000   THEN '1. Micro (< 1K)'
           WHEN goal < 10000  THEN '2. Small (1K - 10K)'
           WHEN goal < 50000  THEN '3. Medium (10K - 50K)'
           WHEN goal < 100000 THEN '4. Large (50K - 100K)'
           ELSE                    '5. Very Large (100K+)'
       END                                                             AS goal_range,
       COUNT(*)                                                        AS total_projects,
       COUNT(*) FILTER (WHERE state = 'successful')                    AS successful_projects,
       ROUND(100.0 * COUNT(*) FILTER (WHERE state = 'successful') / COUNT(*), 2) AS success_percentage
FROM project
GROUP BY 1
ORDER BY 1;

-- ---------------------------------------------------------------------
-- 12. Staff pick vs success and backers
-- ---------------------------------------------------------------------
SELECT staff_pick,
       COUNT(*)                                                        AS total_projects,
       ROUND(100.0 * COUNT(*) FILTER (WHERE state = 'successful') / COUNT(*), 2) AS success_percentage,
       ROUND(AVG(backers_count), 0)                                    AS avg_backers
FROM project
GROUP BY staff_pick;

-- ---------------------------------------------------------------------
-- 13. Top 5 cities by number of projects
-- ---------------------------------------------------------------------
SELECT l.displayable_name   AS city,
       COUNT(*)             AS no_of_projects
FROM project p
JOIN location l ON l.id = p.location_id
GROUP BY l.displayable_name
ORDER BY no_of_projects DESC
LIMIT 5;

-- ---------------------------------------------------------------------
-- 14. Top 3 categories by amount raised in each year (window function)
-- ---------------------------------------------------------------------
WITH cat_year AS (
    SELECT EXTRACT(YEAR FROM p.created_date) AS year,
           c.name                            AS category,
           SUM(p.usd_pledged)                AS amount_raised_usd
    FROM project p
    JOIN category c ON c.id = p.category_id
    WHERE p.state = 'successful'
    GROUP BY 1, 2
)
SELECT *
FROM (SELECT *, RANK() OVER (PARTITION BY year ORDER BY amount_raised_usd DESC) AS rnk
      FROM cat_year) ranked
WHERE rnk <= 3
ORDER BY year, rnk;
