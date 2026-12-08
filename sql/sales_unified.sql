-- =====================================================================
-- E-commerce Sales Dashboard (Looker Studio) - custom query
-- Course project (GoIT Data Analyst). One unified sales table for the
-- dashboard: online and offline (store) orders at order-item level.
--
-- Source tables (8):
--   online : orders_sql_project, order_items_sql_project, payments_sql_project
--   offline: store_orders, store_order_items, store_payments
--   shared : products_sql_project, users_sql_project
-- The Revenue field is a calculated field in Looker Studio (not in this query).
-- =====================================================================

-- ---------- ONLINE sales ----------
select 'Online'                                  as channel,
       'ON-' || online_orders.order_id::text     as order_id,       -- prefix keeps ids unique across channels
       online_orders.order_date                  as order_date,
       online_orders.user_id                     as user_id,
       online_items.product_id                   as product_id,
       online_products.product_name              as product_name,
       online_products.product_category          as product_category,
       online_products.product_brand             as product_brand,
       online_products.product_price             as product_price,
       online_items.quantity                     as quantity,
       users.user_city                           as user_city,
       users.loyalty_status                      as loyalty_status,
       online_payments.payment_method            as payment_method,
       online_payments.payment_status            as payment_status
from project.orders_sql_project                  as online_orders
left join project.order_items_sql_project        as online_items
  on online_orders.order_id = online_items.order_id
left join project.products_sql_project           as online_products
  on online_items.product_id = online_products.product_id
left join project.users_sql_project              as users
  on online_orders.user_id = users.user_id
left join project.payments_sql_project           as online_payments
  on online_orders.order_id = online_payments.order_id

union all

-- ---------- OFFLINE (store) sales ----------
select 'Offline'                                 as channel,
       'OFF-' || store_orders.store_order_id::text as order_id,
       store_orders.order_date                   as order_date,
       store_orders.user_id                      as user_id,
       store_items.product_id                    as product_id,
       store_products.product_name               as product_name,
       store_products.product_category           as product_category,
       store_products.product_brand              as product_brand,
       store_products.product_price              as product_price,
       store_items.quantity                      as quantity,
       store_users.user_city                     as user_city,
       -- store buyers without a customer record are labelled explicitly ("Unknown customer")
       coalesce(store_users.loyalty_status, 'Невідомий клієнт') as loyalty_status,
       store_payments.payment_method             as payment_method,
       store_payments.payment_status             as payment_status
from project.store_orders                        as store_orders
left join project.store_order_items              as store_items
  on store_orders.store_order_id = store_items.store_order_id
left join project.products_sql_project           as store_products
  on store_items.product_id = store_products.product_id
left join project.users_sql_project              as store_users
  on store_orders.user_id = store_users.user_id
left join project.store_payments                 as store_payments
  on store_orders.store_order_id = store_payments.store_order_id;
