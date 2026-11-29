SELECT cause, category, SUM(min_delay) AS minutes_lost, COUNT(*) AS delays
FROM ttc.main.subway_delays
WHERE min_delay > 0 AND year = 2024
GROUP BY ALL
ORDER BY minutes_lost DESC
LIMIT 15
