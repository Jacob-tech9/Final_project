use fixforward;
-- Question 1: Find shortages reported in at least two months.
SELECT group_key, category_key,
       COUNT(*) AS shortage_cases,
       COUNT(DISTINCT EXTRACT(YEAR_MONTH FROM event_date)) AS months
FROM fixforward.repair_attempts_with_groups
WHERE country = 'NLD'
  AND repair_status = 'End of life'
  AND TRIM(repair_barrier_if_end_of_life) = 'Spare parts not available'
  AND group_key IS NOT NULL
GROUP BY group_key, category_key
HAVING months >= 2
ORDER BY months DESC, shortage_cases DESC;

-- Look up the repair groups shown in your result.
SELECT group_key, group_identifier, data_provider
FROM fixforward.repair_groups
WHERE group_key IN (41, 68, 127);

-- Look up the product categories shown in your result.
SELECT category_key, product_category
FROM fixforward.product_categories
WHERE category_key IN (5, 6, 17, 22, 30);

-- Question 2: Which categories had the most shortages, and how many groups reported them?
SELECT c.product_category,
       COUNT(*) AS shortage_cases,
       COUNT(DISTINCT r.group_key) AS groups_reporting
FROM fixforward.repair_attempts_with_groups AS r
JOIN fixforward.product_categories AS c USING (category_key)
WHERE r.country = 'NLD'
  AND r.repair_status = 'End of life'
  AND TRIM(r.repair_barrier_if_end_of_life) = 'Spare parts not available'
GROUP BY c.item_type, c.product_category
ORDER BY shortage_cases DESC;

-- step 2: Calculate the shortage rate.
SELECT c.product_category,
       COUNT(*) AS recorded_barriers,
       ROUND(100.0 * AVG(
           CASE WHEN TRIM(r.repair_barrier_if_end_of_life) = 'Spare parts not available'
                THEN 1 ELSE 0 END
       ), 1) AS shortage_rate_pct
FROM fixforward.repair_attempts_with_groups AS r
JOIN fixforward.product_categories AS c USING (category_key)
WHERE r.country = 'NLD'
  AND r.repair_status = 'End of life'
  AND TRIM(r.repair_barrier_if_end_of_life) <> ''
GROUP BY c.item_type, c.product_category
ORDER BY shortage_rate_pct DESC;

-- Pull the repair notes for coffee-maker shortages.
SELECT r.id, r.event_date, r.group_key, r.brand,
       NULLIF(TRIM(r.problem), '') AS repair_note
FROM fixforward.repair_attempts_with_groups AS r
JOIN fixforward.product_categories AS c USING (category_key)
WHERE r.country = 'NLD'
  AND r.repair_status = 'End of life'
  AND c.product_category = 'Coffee maker'
  AND TRIM(r.repair_barrier_if_end_of_life) = 'Spare parts not available'
ORDER BY r.event_date;