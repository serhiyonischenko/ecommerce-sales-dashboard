# E-commerce Sales Dashboard: revenue by customers, products and cities

> **Course project** (GoIT Data Analyst, Looker Studio module). Dataset provided by the course. Tools: **SQL (PostgreSQL / BigQuery-style custom query), Looker Studio**.

**[▶ Open the live dashboard](https://datastudio.google.com/reporting/07a2c700-2d55-42ad-9c87-2fa988b3861d)** *(the dashboard text is in Ukrainian)*

![Dashboard](images/dashboard.png)

## Task
Build a dashboard that shows the **structure of revenue by customers, products and cities** for online and offline (store) sales, with filters for payment method, payment status, customer status and sales channel.

## Data
8 source tables with orders, order items and payments for two sales channels, plus shared product and customer tables:

| Channel | Tables |
|---|---|
| Online | `orders_sql_project`, `order_items_sql_project`, `payments_sql_project` |
| Offline (stores) | `store_orders`, `store_order_items`, `store_payments` |
| Shared | `products_sql_project`, `users_sql_project` |

## What I did
1. **Wrote one custom SQL query** ([`sql/sales_unified.sql`](sql/sales_unified.sql)) that joins each channel's orders, items, products, customers and payments with `LEFT JOIN` and combines the channels with `UNION ALL` into one order-item-level table.
2. **Made order ids unique across channels** with `ON-` / `OFF-` prefixes, so that orders from different channels never collide when counted.
3. **Handled anonymous store buyers:** offline orders without a customer record get the loyalty status "Невідомий клієнт" (unknown customer) so their revenue stays visible instead of dropping out of the report.
4. **Connected the query to Looker Studio** and created the `Revenue` calculated field.
5. **Built the dashboard:** 5 KPI tiles, 4 visuals with cross-filtering, a date range control and 4 dropdown filters.

## Dashboard contents
- **KPIs:** unique customers, orders, total revenue, unique products, cities.
- **Revenue by customer loyalty level** (bar chart).
- **Products ranked by revenue** (table).
- **Revenue map** by city (bubble map).
- **Revenue over time by sales channel** (Online vs Offline line chart).

For the period 1 Jan – 1 Apr 2024 the dashboard shows **475 orders from 50 customers, revenue of about 31.4 M UAH, 25 products and 15 cities**. The largest revenue segment is "unknown customer" (store purchases without a customer record), and the top product by revenue is "Лампа Max 25" (about 2.65 M UAH).

## Repository
| Path | What it is |
|---|---|
| `sql/sales_unified.sql` | Custom query used as the Looker Studio data source |
| `images/dashboard.png` | Dashboard screenshot |

*Author: [Serhiy Onischenko](https://github.com/serhiyonischenko)*
