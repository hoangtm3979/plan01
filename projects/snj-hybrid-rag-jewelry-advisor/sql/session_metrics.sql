CREATE TABLE commerce_event (
 event_id TEXT PRIMARY KEY NOT NULL, session_id TEXT NOT NULL, event_time TEXT NOT NULL,
 event_name TEXT NOT NULL CHECK(event_name IN ('session_start','view_item','add_to_cart','begin_checkout','purchase','search')),
 product_id TEXT, transaction_id TEXT,
 CHECK(event_name!='purchase' OR transaction_id IS NOT NULL)
);
CREATE UNIQUE INDEX unique_purchase ON commerce_event(transaction_id) WHERE event_name='purchase';
CREATE VIEW session_funnel AS SELECT session_id,
 MAX(CASE WHEN event_name='view_item' THEN 1 ELSE 0 END) AS viewed,
 MAX(CASE WHEN event_name='add_to_cart' THEN 1 ELSE 0 END) AS carted,
 MAX(CASE WHEN event_name='begin_checkout' THEN 1 ELSE 0 END) AS checkout,
 MAX(CASE WHEN event_name='purchase' THEN 1 ELSE 0 END) AS purchased
 FROM commerce_event GROUP BY session_id;
CREATE VIEW funnel_summary AS SELECT COUNT(*) AS sessions,SUM(viewed) AS viewed_sessions,
 SUM(carted) AS cart_sessions,SUM(checkout) AS checkout_sessions,SUM(purchased) AS purchase_sessions,
 1.0*SUM(purchased)/NULLIF(COUNT(*),0) AS purchase_session_rate FROM session_funnel;
