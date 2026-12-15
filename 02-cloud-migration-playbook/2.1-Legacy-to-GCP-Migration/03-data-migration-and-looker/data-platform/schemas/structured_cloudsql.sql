CREATE SCHEMA IF NOT EXISTS app;
CREATE TABLE IF NOT EXISTS app.orders (
 order_id bigint PRIMARY KEY,
 amount numeric(18,2) NOT NULL,
 updated_at timestamptz NOT NULL
);
CREATE INDEX IF NOT EXISTS orders_updated ON app.orders(updated_at);
