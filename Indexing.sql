Select * from olist_customers_dataset
Select * from olist_geolocation_dataset
Select * from olist_order_items_dataset
Select * from olist_order_payments_dataset
Select * from olist_order_reviews_dataset
Select * from olist_orders_dataset
Select * from olist_products_dataset
Select * from olist_sellers_dataset
Select * from product_category_name_translation



--Create INDEXES

--ORDERS INDEX
CREATE INDEX IF NOT EXISTS ix_orders_order_id on olist_orders_dataset(order_id);
CREATE INDEX IF NOT EXISTS ix_orders_customer_id on olist_orders_dataset(customer_id);
CREATE INDEX IF NOT EXISTS ix_orders_purchase_date on olist_orders_dataset(order_purchase_timestamp);

--ORDER item
CREATE INDEX IF NOT EXISTS ix_item_order_id on olist_order_items_dataset(order_id);
CREATE INDEX IF NOT EXISTS ix_item_product_id on olist_order_items_dataset(product_id);
CREATE INDEX IF NOT EXISTS ix_item_seller_id on olist_order_items_dataset(seller_id);


--Customers
CREATE INDEX IF NOT EXISTS ix_customers_customer_id on olist_customers_dataset(customer_id);
CREATE INDEX IF NOT EXISTS ix_customers_customer_state on olist_customers_dataset(customer_state);


-- Payments
CREATE INDEX IF NOT EXISTS ix_payments_order_id ON olist_order_payments_dataset(order_id);

-- Reviews
CREATE INDEX IF NOT EXISTS ix_reviews_order_id ON olist_order_reviews_dataset(order_id);










