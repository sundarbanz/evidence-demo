-- One row per logged delay that actually cost time (min_delay > 0).
SELECT
  date,
  year,
  month,
  weekday,
  hour,
  station,
  line,
  code,
  cause,
  category,
  min_delay,
  min_gap
FROM ttc.main.subway_delays
WHERE min_delay > 0
