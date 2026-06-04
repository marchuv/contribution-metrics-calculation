-- Sample analysis query for customer segmentation
-- This analysis can be run ad-hoc using: dbt run-operation

{{ config(materialized='view') }}

-- Customer Lifetime Value Analysis
with customer_ltv as (
    select
        customer_id,
        sum(total_revenue) as lifetime_value,
        count(distinct order_year || '-' || order_quarter) as active_quarters,
        max(last_order_date) as most_recent_order,
        min(first_order_date) as first_order,
        
        -- Calculate customer age in days
        max(last_order_date) - min(first_order_date) as customer_age_days,
        
        -- Average quarterly revenue
        sum(total_revenue) / nullif(count(distinct order_year || '-' || order_quarter), 0) as avg_quarterly_revenue
        
    from {{ ref('int_customer_contribution_metrics') }}
    group by customer_id
),

customer_segments as (
    select
        *,
        case 
            when lifetime_value >= 5000 and active_quarters >= 4 then 'VIP'
            when lifetime_value >= 2000 and active_quarters >= 2 then 'Loyal'
            when lifetime_value >= 500 then 'Regular'
            else 'New'
        end as customer_segment,
        
        -- Recency, Frequency, Monetary scoring
        ntile(5) over (order by most_recent_order desc) as recency_score,
        ntile(5) over (order by active_quarters) as frequency_score,
        ntile(5) over (order by lifetime_value) as monetary_score
        
    from customer_ltv
)

select * from customer_segments