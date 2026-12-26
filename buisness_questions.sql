-- Q3: Night share since launch
SELECT
  ROUND(100.0 * AVG(CASE WHEN is_night THEN 1 ELSE 0 END), 2) AS night_share_pct
FROM cleaned_orders
WHERE created_at_ist >= '2026-09-28';

-- Q4, Q5, Q9: Night vs Day
SELECT is_night,
  COUNT(*) AS orders,
  ROUND(AVG(gmv), 2) AS aov,
  ROUND(100.0 * AVG(CASE WHEN delivered_minutes <= promised_minutes
                    THEN 1 ELSE 0 END), 2) AS on_time_pct,
  ROUND(100.0 * SUM(refund_amt) / SUM(gmv), 2) AS refund_rate_pct
FROM cleaned_orders
WHERE created_at_ist >= '2026-09-28'
GROUP BY is_night;

-- Q8: Night repeat rate
SELECT ROUND(100.0 * AVG(CASE WHEN night_orders >= 2 THEN 1 ELSE 0 END), 2)
       AS repeat_rate_pct
FROM (
  SELECT customer_id, COUNT(*) AS night_orders
  FROM cleaned_orders
  WHERE created_at_ist >= '2026-09-28' AND is_night = TRUE
  GROUP BY customer_id
) t;
