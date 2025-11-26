SELECT DISTINCT
  TRIM(UPPER(token_id)) AS token_id
  , TRIM(token_name) AS token_name
  , TRIM(category) AS category
FROM raw_token
WHERE 1=1
  AND token_id IS NOT NULL