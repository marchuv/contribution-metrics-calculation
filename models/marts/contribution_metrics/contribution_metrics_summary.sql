{{
  config(
    materialized='table'
  )
}}

-- Final contribution metrics model
-- This model provides comprehensive contribution metrics for business analysis

with customer_metrics as (
    select * from {{ ref('int_customer_contribution_metrics') }}
),

contribution_metrics as (
    select
        customer_id,
        order_year,
        order_quarter,
        order_month,
        
        -- Core revenue metrics
        total_revenue,
        avg_revenue_per_order_line,
        avg_order_value,
        
        -- Volume metrics
        total_orders,
        total_line_items,
        total_quantity,
        
        -- Engagement metrics
        unique_products_purchased,
        orders_per_month_active,
        
        -- Time-based metrics
        first_order_date,
        last_order_date,
        
        -- Contribution scoring (can be customized based on business logic)
        case
            when total_revenue >= 1000 and total_orders >= 5 then 'High'
            when total_revenue >= 500 and total_orders >= 3 then 'Medium'
            when total_revenue >= 100 and total_orders >= 1 then 'Low'
            else 'Minimal'
        end as contribution_tier,
        
        -- Revenue percentile within period (for relative contribution)
        percent_rank() over (
            partition by order_year, order_quarter 
            order by total_revenue
        ) as revenue_percentile,
        
        -- Customer lifetime indicators
        case 
            when last_order_date = max(last_order_date) over (partition by customer_id) 
            then 'Active'
            else 'Inactive'
        end as customer_status,
        
        -- Metadata
        current_timestamp as calculated_at
        
    from customer_metrics
)

select * from contribution_metrics