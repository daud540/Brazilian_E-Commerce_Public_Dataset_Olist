# Brazilian_E-Commerce_Public_Dataset_Olist
Data analytics showcasing customer behavior using sql,power_bi
# 🛒 Olist E-Commerce End-to-End Analytics & BI Project

![PostgreSQL](https://img.shields.io/badge/PostgreSQL-316192?style=for-the-badge&logo=postgresql&logoColor=white)
![Power BI](https://img.shields.io/badge/Power%20BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)
![SQL](https://img.shields.io/badge/SQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)

## 📌 Project Overview
This project delivers an end-to-end relational data warehouse and Business Intelligence solution built on the **Brazilian E-Commerce Public Dataset by Olist**. Starting from 9 normalized raw tables in PostgreSQL, the pipeline implements foreign key constraints, performance-tuning indexes, and analytical SQL views (`bi_dim_*` and `bi_fact_*`) that feed directly into a multi-page **Power BI** interactive report.

The objective is to transform raw transactional e-commerce logs into actionable insights covering revenue trends, logistics & delivery delays, customer satisfaction, seller performance, and product category profitability.

---

## 🏗️ Data Architecture & Workflow

```text
┌─────────────────────┐      ┌──────────────────────┐      ┌─────────────────────┐      ┌─────────────────────┐
│   Raw Olist CSVs    │ ───▶ │   PostgreSQL DB      │ ───▶ │  Analytical Views   │ ───▶ │  Power BI Report    │
│  (9 Source Tables)  │      │ (PK/FK & B-Tree Idx) │      │ (Star-Schema Ready) │      │  (7 Report Pages)   │
└─────────────────────┘      └──────────────────────┘      └─────────────────────┘      └─────────────────────┘
```

### 1. Database Schema & Referential Integrity (`Ecommerce_schemas.sql`)
Designed a 9-table relational schema enforcing primary and foreign key relationships across the core entities:
* **Dimension Tables:** `olist_customers_dataset`, `olist_products_dataset`, `olist_sellers_dataset`, `olist_geolocation_dataset`, and `product_category_name_translation`.
* **Fact / Transactional Tables:** `olist_orders_dataset`, `olist_order_items_dataset`, `olist_order_payments_dataset`, and `olist_order_reviews_dataset`.
* **Constraints:** Enforced referential integrity linking `orders` to `customers`, and `order_items`, `order_payments`, and `order_reviews` to their parent `orders`, `products`, and `sellers`.

### 2. Query Optimization & Indexing (`Indexing.sql`)
Created targeted B-Tree indexes on high-cardinality join keys and filtering columns to accelerate view execution and BI data refreshes:
* **Orders:** `order_id`, `customer_id`, `order_purchase_timestamp`
* **Order Items:** `order_id`, `product_id`, `seller_id`
* **Customers:** `customer_id`, `customer_state`
* **Payments & Reviews:** `order_id`

### 3. BI Analytical Layer (`Views.sql`)
Engineered four modular PostgreSQL views to clean, enrich, and denormalize data for Power BI consumption:
* **`bi_dim_product`**: Translates Portuguese category names into English using `COALESCE` and calculates physical product volume (`volume_cm3 = length * height * width`).
* **`bi_fact_review_latest`**: Deduplicates multiple reviews per order using PostgreSQL's `DISTINCT ON (order_id)` ordered by `review_creation_date DESC` to retain the most recent customer feedback.
* **`bi_fact_order`**: Enriches order records with customer geography, truncates timestamps to `purchase_date` and `purchase_month`, calculates actual `delivery_days`, and flags late shipments (`is_late`).
* **`bi_fact_sales`**: Master analytical view joining line-item pricing and freight with order metrics, English product categories, latest review scores, payment types/installments, and seller locations.

---

## 📊 Power BI Dashboard Highlights
The `.pbix` report connects directly to the PostgreSQL analytical views and spans **7 interactive pages** designed with a clean Fluent theme:
* **Executive Sales Overview:** Total GMV, order volume, average order value (AOV), freight ratio, and monthly revenue growth.
* **Logistics & Delivery Performance:** Actual vs. estimated delivery timelines, late delivery rates (`is_late`), and state-level shipping bottlenecks.
* **Customer Satisfaction & Reviews:** Distribution of review scores (1–5 stars) and correlation analysis between late deliveries and low review ratings.
* **Product & Category Insights:** Top-performing English product categories by revenue, order count, and physical shipping volume (`volume_cm3`).
* **Customer & Seller Geography:** Regional breakdown across Brazilian states (`customer_state` vs. `seller_state`) highlighting cross-state trade flows.
* **Payment Behavior:** Breakdown of payment methods (credit card, boleto, voucher, debit) and installment distributions.

---

## 📂 Repository Structure

```text
├── Ecommerce_schemas.sql        # DDL scripts for table creation and PK/FK constraints
├── Indexing.sql                 # B-Tree indexes for join and timestamp optimization
├── Views.sql                    # Analytical BI views (bi_dim_product, bi_fact_*)
├── Ecommerce Dashboard.pbix     # Multi-page interactive Power BI dashboard
└── README.md                    # Project documentation
```

---

## 🚀 How to Reproduce

1. **Clone the Repository**
   ```bash
   git clone [https://github.com/](https://github.com/)<your-username>/<repo-name>.git
   cd <repo-name>
   ```
2. **Set Up PostgreSQL Database**
   * Create a new PostgreSQL database (e.g., `olist_ecommerce`).
   * Run `Ecommerce_schemas.sql` to create the 9 tables and foreign key constraints.
   * Import the [Olist Kaggle Dataset](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce) CSV files into their respective tables.
3. **Apply Indexes & Build Views**
   * Execute `Indexing.sql` to create performance indexes.
   * Execute `Views.sql` to generate `bi_dim_product`, `bi_fact_review_latest`, `bi_fact_order`, and `bi_fact_sales`.
4. **Open in Power BI**
   * Open `Ecommerce Dashboard.pbix` in **Power BI Desktop**.
   * Navigate to **Transform Data → Data Source Settings**, update the PostgreSQL server/database credentials to match your local instance, and click **Refresh**.

---
## 4.There 9 csv files are available at Kaggle viz .

1. Customers Dataset - olist_customers_dataset.csv
This dataset has information about the customer and its location. Use it to identify unique customers in the orders dataset and to find the orders delivery location.
Each order is assigned to a unique customer id. This means that the same customer will get different ids for different orders. The purpose of having a customerunique_id on the dataset is to allow you to identify customers that made repurchases at the store. Otherwise we have to find that each order had a different customer associated with it.

2. Geolocation Dataset - olist_geolocation_dataset.csv
This dataset has information Brazilian zip codes and its lat/lng coordinates. Use it to plot maps and find distances between sellers and customers.

3. Order Items Dataset - olist_order_items_dataset.csv
This dataset includes data about the items purchased within each order.
Example:
The order_id = 00143d0f86d6fbd9f9b38ab440ac16f5 has 3 items (same product). Each item has the freight calculated according to its measures and weight. To get the total freight value for each order you just have to sum.
The total order_item value is: 21.33 * 3 = 63.99
The total freight value is: 15.10 * 3 = 45.30
The total order value (product + freight) is: 45.30 + 63.99 = 109.29

4. Payments Dataset - olist_order_payments_dataset.csv
This dataset includes data about the orders payment options.

5. Order Reviews Dataset - olist_order_reviews_dataset.csv
This dataset includes data about the reviews made by the customers.
After a customer purchases the product from Olist Store a seller gets notified to fulfill that order. Once the customer receives the product, or the estimated delivery date is due, the customer gets a satisfaction survey by email where he can give a note for the purchase experience and write down some comments.

6. Order Dataset - olist_orders_dataset.csv
This is the core dataset. From each order you might find all other information.

7. Products Dataset - olist_products_dataset.csv
This dataset includes data about the products sold by Olist.

8. Sellers Dataset - olist_sellers_dataset.csv
This dataset includes data about the sellers that fulfilled orders made at Olist. Use it to find the seller location and to identify which seller fulfilled each product.

9. Category Name Translation - product_category_name_translation.csv
Translates the product category name to english.
This is a real commercial data published by Olist


## 🛠️ Tech Stack
* **Database:** PostgreSQL (DDL, Constraints, Indexing, Views, `DISTINCT ON`, Date Truncation)
* **Business Intelligence:** Microsoft Power BI Desktop (Data Modeling, DAX, Interactive Visuals)
* **Dataset:** Brazilian E-Commerce Public Dataset by Olist
