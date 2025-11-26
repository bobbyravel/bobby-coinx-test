SELECT
  a.user_id
  , a.user_region
  , a.first_event
  , a.first_token_category
  , a.first_event_date
  , DATE(b.trade_created_time) AS event_date
  , DATE_DIFF(DATE(b.trade_created_time), a.first_event_date, DAY) AS days_since_first_event
FROM `xcoin_pintu_demo.mart_user_first_event` a
  LEFT JOIN `xcoin_pintu_demo.stg_trade` b
    ON a.user_id = b.user_id
    AND b.status = 'FILLED'