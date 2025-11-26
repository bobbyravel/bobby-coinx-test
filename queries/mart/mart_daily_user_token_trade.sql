SELECT
  a.trade_id
  , a.user_id
  , a.token_id
  , b.token_name
  , b.category
  , a.side
  , a.price_usd
  , a.quantity
  , a.trade_created_time
  , a.trade_updated_time
FROM fct_trade a
  LEFT JOIN dim_token b
    ON a.token_id = b.token_id