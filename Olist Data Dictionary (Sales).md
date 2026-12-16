
> **Last updated:** TBD  
> **Database:** PostgreSQL  
> **Status:** In progress

## How to use this document

- Column names are taken from the dataset description on Kaggle. **Verify each one against the actual table.**
- `TBD` marks anything not yet explored. Fill it in after querying the data.
- For each table, follow the same exploration routine: row count, sample rows, key, `NULL` counts, min/max values.
- Anything unusual goes into the **Data Quality Notes** section at the end.

---

## 1. Table Index

| Table                               | Status | Row count | Grain (one row represents) | Key |
| ----------------------------------- | ------ | --------- | -------------------------- | --- |
| `orders`                            | ⬜      | TBD       | TBD                        | TBD |
| `order_items`                       | ⬜      | TBD       | TBD                        | TBD |
| `products`                          | ⬜      | TBD       | TBD                        | TBD |
| `sellers`                           | ⬜      | TBD       | TBD                        | TBD |
| `order_payments`                    | ⬜      | TBD       | TBD                        | TBD |
| `order_reviews`                     | ⬜      | TBD       | TBD                        | TBD |
| `customers`                         | ⬜      | TBD       | TBD                        | TBD |
| `geolocation`                       | ⬜      | TBD       | TBD                        | TBD |
| `product_category_name_translation` | ⬜      | TBD       | TBD                        | TBD |

Status: ⬜ not started, 🟨 in progress, ✅ done

---

## 2. Table Details

### 2.1 `orders`

- **Description:** TBD
- **Row count:** TBD
- **Grain:** TBD
- **Primary key:** TBD
- **Foreign keys:** TBD
- **Time range:** TBD to TBD

|Column|Type|Description|% Missing|Notes|
|---|---|---|---|---|
|`order_id`|TBD|TBD|TBD|TBD|
|`customer_id`|TBD|TBD|TBD|TBD|
|`order_status`|TBD|TBD|TBD|Possible values: TBD|
|`order_purchase_timestamp`|TBD|TBD|TBD|TBD|
|`order_approved_at`|TBD|TBD|TBD|TBD|
|`order_delivered_carrier_date`|TBD|TBD|TBD|TBD|
|`order_delivered_customer_date`|TBD|TBD|TBD|TBD|
|`order_estimated_delivery_date`|TBD|TBD|TBD|TBD|

**Questions to answer:**

- [ ] Is `order_id` unique?
- [ ] What are all the `order_status` values and how many rows has each?
- [ ] Why do some orders have no delivery date?

---

### 2.2 `order_items`

- **Description:** TBD
- **Row count:** TBD
- **Grain:** TBD
- **Primary key:** TBD
- **Foreign keys:** TBD

|Column|Type|Description|% Missing|Notes|
|---|---|---|---|---|
|`order_id`|TBD|TBD|TBD|TBD|
|`order_item_id`|TBD|TBD|TBD|TBD|
|`product_id`|TBD|TBD|TBD|TBD|
|`seller_id`|TBD|TBD|TBD|TBD|
|`shipping_limit_date`|TBD|TBD|TBD|TBD|
|`price`|TBD|TBD|TBD|TBD|
|`freight_value`|TBD|TBD|TBD|TBD|

**Questions to answer:**

- [ ] What does `order_item_id` mean? Is it the item's position within the order?
- [ ] Are there orders with more than one seller?
- [ ] What are the min and max of `price` and `freight_value`?

---

### 2.3 `products`

- **Description:** TBD
- **Row count:** TBD
- **Grain:** TBD
- **Primary key:** TBD

|Column|Type|Description|% Missing|Notes|
|---|---|---|---|---|
|`product_id`|TBD|TBD|TBD|TBD|
|`product_category_name`|TBD|TBD|TBD|In Portuguese|
|`product_name_lenght`|TBD|TBD|TBD|Spelled this way in the source|
|`product_description_lenght`|TBD|TBD|TBD|Spelled this way in the source|
|`product_photos_qty`|TBD|TBD|TBD|TBD|
|`product_weight_g`|TBD|TBD|TBD|TBD|
|`product_length_cm`|TBD|TBD|TBD|TBD|
|`product_height_cm`|TBD|TBD|TBD|TBD|
|`product_width_cm`|TBD|TBD|TBD|TBD|

**Questions to answer:**

- [ ] How many products have no category?
- [ ] Does every category exist in the translation table?

---

### 2.4 `sellers`

- **Description:** TBD
- **Row count:** TBD
- **Grain:** TBD
- **Primary key:** TBD

|Column|Type|Description|% Missing|Notes|
|---|---|---|---|---|
|`seller_id`|TBD|TBD|TBD|TBD|
|`seller_zip_code_prefix`|TBD|TBD|TBD|TBD|
|`seller_city`|TBD|TBD|TBD|TBD|
|`seller_state`|TBD|TBD|TBD|TBD|

**Questions to answer:**

- [ ] Does every `seller_id` in `order_items` exist here?
- [ ] Are there sellers with no orders?

---

### 2.5 `order_payments`

- **Description:** TBD
- **Row count:** TBD
- **Grain:** TBD
- **Primary key:** TBD

|Column|Type|Description|% Missing|Notes|
|---|---|---|---|---|
|`order_id`|TBD|TBD|TBD|TBD|
|`payment_sequential`|TBD|TBD|TBD|TBD|
|`payment_type`|TBD|TBD|TBD|Possible values: TBD|
|`payment_installments`|TBD|TBD|TBD|TBD|
|`payment_value`|TBD|TBD|TBD|TBD|

**Questions to answer:**

- [ ] How many orders have more than one payment row?
- [ ] Does the sum of `payment_value` per order equal the sum of `price` + `freight_value`?

---

### 2.6 `order_reviews`

- **Description:** TBD
- **Row count:** TBD
- **Grain:** TBD
- **Primary key:** TBD

|Column|Type|Description|% Missing|Notes|
|---|---|---|---|---|
|`review_id`|TBD|TBD|TBD|TBD|
|`order_id`|TBD|TBD|TBD|TBD|
|`review_score`|TBD|TBD|TBD|Possible values: TBD|
|`review_comment_title`|TBD|TBD|TBD|TBD|
|`review_comment_message`|TBD|TBD|TBD|TBD|
|`review_creation_date`|TBD|TBD|TBD|TBD|
|`review_answer_timestamp`|TBD|TBD|TBD|TBD|

**Questions to answer:**

- [ ] Is `review_id` unique? Is `order_id` unique?
- [ ] How many orders have more than one review?
- [ ] What share of reviews have no comment?

---

### 2.7 `customers`

- **Description:** system have 1 primary key `customer_id`. Each order is assigned to unique `customer_id` and if one customer ordered multiple times he will have multiple `customer_id`
- **Row count:** 99441
- **Grain:** each row represents the customer of the order
- **Primary key:** `customer_id` and `customer_unique_id`

| Column                     | Type   | Description                                                       | % Missing | Notes                                                  |
| -------------------------- | ------ | ----------------------------------------------------------------- | --------- | ------------------------------------------------------ |
| `customer_id`              | `TEXT` | key to the orders dataset. Each order has a unique `customer_id`. | 0         | the primary key                                        |
| `customer_unique_id`       | `TEXT` | unique identifier of a customer.                                  | 0         | the actual identity of the customer                    |
| `customer_zip_code_prefix` | `TEXT` | first five digits of customer zip code                            |           | foreign key to the geolocation dataset.                |
| `customer_city`            | `TEXT` | customer city name                                                | 0         | 4119 distinct values; most common is `Sao Paulo` (16%) |
| `customer_state`           | `TEXT` | customer state                                                    | 0         | 27 distinct values; most common is `SP` (42%)          |

**Questions to answer:**

- [ ] What is the difference between `customer_id` and `customer_unique_id`? Compare the distinct counts of each.
		3345 customers, by subtracting 99441 which represents the total orders and 96096 which represents the total unique customers
	
- [ ] How many real customers (`customer_unique_id`) have more than one order?
		2997 customers have more than one order and their total orders are 6342 orders
```sql
WITH repeat_customers AS (
		SELECT customer_unique_id,
		COUNT(*) AS order_count
		FROM	raw.customers
		GROUP BY customer_unique_id
		HAVING COUNT(*)>1)
		
SELECT COUNT(*) AS repeat_customer_count,
SUM(order_count) AS total_orders_by_repeated_customers
FROM repeat_customers;
```
![[Pasted image 20261215161224.png]]
---

### 2.8 `geolocation`

- **Description:** TBD
- **Row count:** TBD
- **Grain:** TBD
- **Primary key:** TBD (is there a unique key?)

|Column|Type|Description|% Missing|Notes|
|---|---|---|---|---|
|`geolocation_zip_code_prefix`|TBD|TBD|TBD|TBD|
|`geolocation_lat`|TBD|TBD|TBD|TBD|
|`geolocation_lng`|TBD|TBD|TBD|TBD|
|`geolocation_city`|TBD|TBD|TBD|TBD|
|`geolocation_state`|TBD|TBD|TBD|TBD|

**Questions to answer:**

- [ ] How many rows exist per zip code prefix? What goes wrong if this table is joined directly?
- [ ] Are there coordinates outside Brazil's boundaries?

---

### 2.9 `product_category_name_translation`

- **Description:** TBD
- **Row count:** TBD
- **Grain:** TBD
- **Primary key:** TBD

|Column|Type|Description|% Missing|Notes|
|---|---|---|---|---|
|`product_category_name`|TBD|TBD|TBD|TBD|
|`product_category_name_english`|TBD|TBD|TBD|TBD|

---

## 3. Relationships

|From (table.column)|To (table.column)|Relationship type|Verified?|
|---|---|---|---|
|`orders.customer_id`|`customers.customer_id`|TBD|⬜|
|`order_items.order_id`|`orders.order_id`|TBD|⬜|
|`order_items.product_id`|`products.product_id`|TBD|⬜|
|`order_items.seller_id`|`sellers.seller_id`|TBD|⬜|
|`order_payments.order_id`|`orders.order_id`|TBD|⬜|
|`order_reviews.order_id`|`orders.order_id`|TBD|⬜|
|`customers.customer_zip_code_prefix`|`geolocation.geolocation_zip_code_prefix`|TBD|⬜|
|`sellers.seller_zip_code_prefix`|`geolocation.geolocation_zip_code_prefix`|TBD|⬜|
|`products.product_category_name`|`product_category_name_translation.product_category_name`|TBD|⬜|

Relationship type: one-to-one, one-to-many, or many-to-many.

---

## 4. Data Quality Notes

|#|Table|Issue|Rows affected|Decision|
|---|---|---|---|---|
|1|TBD|TBD|TBD|TBD|

---

## 5. Assumptions and Decisions

|#|Decision|Reason|Date|
|---|---|---|---|
|1|TBD|TBD|TBD|

---

## 6. Open Questions

- [ ] TBD

---

## 7. Changelog

|Date|Change|
|---|---|
|TBD|Created the skeleton|

---

## Appendix: Phase 2 (Marketing Funnel)

_Do not start this section until the sales analysis is complete._

### `marketing_qualified_leads`

- **Grain:** TBD
- **Key:** TBD

|Column|Type|Description|% Missing|Notes|
|---|---|---|---|---|
|`mql_id`|TBD|TBD|TBD|TBD|
|`first_contact_date`|TBD|TBD|TBD|TBD|
|`landing_page_id`|TBD|TBD|TBD|TBD|
|`origin`|TBD|TBD|TBD|TBD|

### `closed_deals`

- **Grain:** TBD
- **Key:** TBD

|Column|Type|Description|% Missing|Notes|
|---|---|---|---|---|
|`mql_id`|TBD|TBD|TBD|TBD|
|`seller_id`|TBD|TBD|TBD|TBD|
|`sdr_id`|TBD|TBD|TBD|TBD|
|`sr_id`|TBD|TBD|TBD|TBD|
|`won_date`|TBD|TBD|TBD|TBD|
|`business_segment`|TBD|TBD|TBD|TBD|
|`lead_type`|TBD|TBD|TBD|TBD|
|`lead_behaviour_profile`|TBD|TBD|TBD|TBD|
|`has_company`|TBD|TBD|TBD|TBD|
|`has_gp`|TBD|TBD|TBD|TBD|
|`average_stock`|TBD|TBD|TBD|TBD|
|`business_type`|TBD|TBD|TBD|TBD|
|`declared_product_catalog_size`|TBD|TBD|TBD|TBD|
|`declared_monthly_revenue`|TBD|TBD|TBD|TBD|