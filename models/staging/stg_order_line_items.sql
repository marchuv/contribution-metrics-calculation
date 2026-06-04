{{
  config(
    materialized='view'
  )
}}

-- Staging model for order line items
-- This model provides a clean, standardized view of the raw order line items data
-- Apply basic transformations, data cleaning, and column standardization here

with source_data as (
    select * from {{ source('business_mart_live', 'order_line_items') }}
),

staged as (
    select
        order_id,
        line_item_id,
        product_id,
        customer_id,
        quantity,
        unit_price,
        total_amount,
        order_date,
        
        -- Add calculated fields for contribution metrics
        case 
            when total_amount > 0 then total_amount
            else 0 
        end as revenue_amount,
        
        case 
            when quantity > 0 then quantity
            else 0 
        end as valid_quantity,
        
        -- Add date dimensions for time-based analysis
        extract(year from order_date) as order_year,
        extract(month from order_date) as order_month,
        extract(quarter from order_date) as order_quarter,
        date_trunc('week', order_date) as order_week,
        
        -- Add timestamp for data lineage
        current_timestamp as loaded_at
        
    from source_data
    where order_date is not null
      and line_item_id is not null
)

select * from staged