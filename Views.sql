Create or replace view bi_dim_product AS
select 
   p.product_id,
   COALESCE(t.product_category_name_english,p.product_category_name) As category,
   p.product_weight_g,
   p.product_length_cm,
   p.product_height_cm,
   p.product_width_cm,
   (  p.product_length_cm * p.product_height_cm * p.product_width_cm) as volume_cm3
   from olist_products_dataset as p
left join product_category_name_translation as t 
on t.product_category_name = p.product_category_name;




Create or REPLACE view bi_fact_review_latest AS
select distinct on ( r.order_id)
     r.order_id, 
	 r.review_score,
	 r.review_creation_date,
	 r,review_answer_timestamp
from olist_order_reviews_dataset as r
order by r.order_id, r.review_creation_date DESC
NULLS LAST;







CREATE OR REPLACE VIEW bi_fact_order AS
SELECT
  o.order_id,
  o.customer_id,
  o.order_status,
  o.order_purchase_timestamp::date AS purchase_date,
  date_trunc('month', o.order_purchase_timestamp)::date AS purchase_month,
  o.order_delivered_customer_date::date AS delivered_date,
  o.order_estimated_delivery_date::date AS estimated_date,
  CASE
    WHEN o.order_status = 'delivered'
     AND o.order_delivered_customer_date IS NOT NULL
    THEN (o.order_delivered_customer_date::date - o.order_purchase_timestamp::date)
    ELSE NULL
  END AS delivery_days,
  CASE
    WHEN o.order_status = 'delivered'
     AND o.order_delivered_customer_date IS NOT NULL
     AND o.order_estimated_delivery_date IS NOT NULL
     AND o.order_delivered_customer_date::date > o.order_estimated_delivery_date::date
    THEN 1 ELSE 0
  END AS is_late,
  c.customer_unique_id,
  c.customer_city,
  c.customer_state
FROM olist_orders_dataset o
JOIN olist_customers_dataset c ON c.customer_id = o.customer_id;






Create or replace view bi_fact_sales as 
Select 
      oi.order_id,
  oi.order_item_id,
  oi.product_id,
  oi.seller_id,
  oi.shipping_limit_date::date AS shipping_limit_date,
  oi.price,
  oi.freight_value,
  fo.customer_id,
  fo.customer_unique_id,
  fo.order_status,
  fo.purchase_date,
  fo.purchase_month,
  fo.delivered_date,
  fo.estimated_date,
  fo.delivery_days,
  fo.is_late,
  fo.customer_city,
  fo.customer_state,
  dp.category,
  r.review_score,
  p.payment_type,
  p.payment_installments,
  p.payment_value,
  s.seller_city,
  s.seller_state


from olist_order_items_dataset as oi 
join bi_fact_order as fo 
on fo.order_id = oi.order_id
left join bi_dim_product as dp 
on 
dp.product_id = oi.product_id
left join bi_fact_review_latest as r 
on r.order_id = oi.order_id
left join olist_order_payments_dataset as p
on p.order_id = oi.order_id
left join olist_sellers_dataset as s
on s.seller_id = oi.seller_id

















































