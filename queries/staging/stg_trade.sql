SELECT DISTINCT
  TRIM(UPPER(trade_id)) AS trade_id
  , TRIM(UPPER(user_id)) AS user_id
  , TRIM(UPPER(token_id)) AS token_id
  , TRIM(UPPER(side)) AS side
  , SAFE_CAST(price_usd AS BIGNUMERIC) AS price_usd
  , SAFE_CAST(quantity AS BIGNUMERIC) AS quantity
  , TRIM(UPPER(status)) AS status
  , SAFE.PARSE_TIMESTAMP('%Y-%m-%d %H:%M:%S', trade_created_time) AS trade_created_time
  , SAFE.PARSE_TIMESTAMP('%Y-%m-%d %H:%M:%S', trade_updated_time) AS trade_updated_time
  # if company in Jakarta for ex (UTC+7)
  -- , SAFE.PARSE_TIMESTAMP('%Y-%m-%d %H:%M:%S', trade_created_time) + INTERVAL 7 HOUR AS trade_created_time
  -- , SAFE.PARSE_TIMESTAMP('%Y-%m-%d %H:%M:%S', trade_updated_time) + INTERVAL 7 HOUR AS trade_updated_time
FROM raw_trade
WHERE 1=1
  AND trade_id IS NOT NULL
  AND (
    SAFE_CAST(price_usd AS FLOAT64) IS NOT NULL
    AND 
    SAFE_CAST(price_usd AS FLOAT64) > 0
  )
  AND (
    SAFE_CAST(quantity AS FLOAT64) IS NOT NULL
    AND
    SAFE_CAST(quantity AS FLOAT64) > 0
  )