WITH
get_first_activity AS (
  SELECT
    user_id
    , token_id
    , first_event
    , first_event_created
    , first_event_updated
    , DATE(first_event_created) AS first_event_date
  FROM (
    # get first timestamp of created/updated by user & token
    # token_id will be used to get category
    SELECT 
      'TRANSFER' AS first_event
      , receiver_id AS user_id
      , token_id
      , transfer_created_time AS first_event_created
      , transfer_updated_time AS first_event_updated
    FROM fct_p2p_transfer
    WHERE status = 'SUCCESS'

    UNION DISTINCT
    SELECT 
      'TRANSFER' AS first_event
      , sender_id AS user_id
      , token_id
      , transfer_created_time AS first_event_created
      , transfer_updated_time AS first_event_updated
    FROM fct_p2p_transfer
    WHERE status = 'SUCCESS'

    UNION DISTINCT
    SELECT 
      'TRADE' AS first_event
      , user_id
      , token_id
      , trade_created_time AS first_event_created
      , trade_updated_time AS first_event_updated
    FROM fct_trade
    WHERE status = 'FILLED'
  ) a
  # ensuring we retrieve the first event per user from across features as per business requirement
  # to find whether user came from P2P or Trade feature
  # ordered by activity created time - followed up by updated time to handle case of redundant created_time, and lastly by token_id to break any more redundant time possibility
  QUALIFY
    RANK() OVER (PARTITION BY user_id ORDER BY first_event_created, first_event_updated, token_id) = 1
)

SELECT
  a.user_id
  , b.region AS user_region
  , a.first_event
  , c.category AS first_token_category
  , a.first_event_date
FROM get_first_activity a
  LEFT JOIN dim_user b
    ON a.user_id = b.user_id
  LEFT JOIN dim_token c
    ON a.token_id = c.token_id

/**/