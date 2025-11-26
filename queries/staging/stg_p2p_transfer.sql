SELECT DISTINCT
  TRIM(UPPER(transfer_id)) AS transfer_id
  , TRIM(UPPER(sender_id)) AS sender_id
  , TRIM(UPPER(receiver_id)) AS receiver_id
  , TRIM(UPPER(token_id)) AS token_id
  , SAFE_CAST(amount AS BIGNUMERIC) AS amount
  , TRIM(UPPER(status)) AS status
  , SAFE.PARSE_TIMESTAMP('%Y-%m-%d %H:%M:%S', transfer_created_time) AS transfer_created_time
  , SAFE.PARSE_TIMESTAMP('%Y-%m-%d %H:%M:%S', transfer_updated_time) AS transfer_updated_time
  # if company in Jakarta for ex (UTC+7)
  -- , SAFE.PARSE_TIMESTAMP('%Y-%m-%d %H:%M:%S', transfer_created_time) + INTERVAL 7 HOUR AS transfer_created_time
  -- , SAFE.PARSE_TIMESTAMP('%Y-%m-%d %H:%M:%S', transfer_updated_time) + INTERVAL 7 HOUR AS transfer_updated_time
FROM raw_p2p_transfer
WHERE 1=1
  AND transfer_id IS NOT NULL
  AND SAFE_CAST(amount AS FLOAT64) IS NOT NULL
  AND SAFE_CAST(amount AS FLOAT64) > 0