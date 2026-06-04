{{
  config(
    materialized='view'
  )
}}

-- Intermediate model for customer contribution aggregations
-- This model aggregates order line items by customer and time periods

with staged_data as (
    select * from {{ ref('stg_order_line_items') }}
),

customer_metrics as (
    select
        customer_id,
        order_year,
        order_quarter,
        order_month,
        
        -- Revenue metrics
        sum(revenue_amount) as total_revenue,
        avg(revenue_amount) as avg_revenue_per_order_line,
        count(distinct order_id) as total_orders,
        count(line_item_id) as total_line_items,
        
        -- Quantity metrics
        sum(valid_quantity) as total_quantity,
        avg(valid_quantity) as avg_quantity_per_line,
        
        -- Time metrics
        min(order_date) as first_order_date,
        max(order_date) as last_order_date,
        
        -- Product diversity
        count(distinct product_id) as unique_products_purchased,
        
        -- Calculated contribution metrics
        sum(revenue_amount) / nullif(count(distinct order_id), 0) as avg_order_value,
        count(distinct order_id) * 1.0 / count(distinct date_trunc('month', order_date)) as orders_per_month_active
        
    from staged_data
    group by 
        customer_id,
        order_year,
        order_quarter,
        order_month
)

select * from customer_metrics