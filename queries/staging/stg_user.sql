SELECT DISTINCT
  TRIM(UPPER(user_id)) AS user_id
  , region
  , SAFE.PARSE_DATE('%Y-%m-%d', signup_date) AS signup_date
FROM raw_user