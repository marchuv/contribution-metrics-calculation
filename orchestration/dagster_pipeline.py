# Orchestration with Dagster
# Alternative orchestration approach using Dagster

from dagster import asset, AssetExecutionContext, DailyPartitionsDefinition
from dagster_dbt import DbtCliResource, dbt_assets
import subprocess
import os

# Define partitions for daily runs
daily_partitions = DailyPartitionsDefinition(start_date="2024-01-01")

@asset(partitions_def=daily_partitions)
def raw_order_line_items(context: AssetExecutionContext):
    """Raw order line items data from the source system"""
    # This would typically be populated by your ETL process
    # For now, it represents the source data availability
    partition_key = context.partition_key
    context.log.info(f"Processing order line items for date: {partition_key}")
    return partition_key

@dbt_assets(
    manifest=os.path.join(os.path.dirname(__file__), "..", "target", "manifest.json")
)
def contribution_metrics_dbt_assets():
    """dbt assets for contribution metrics calculation"""
    pass

# Job definition for scheduling
from dagster import define_asset_job

contribution_metrics_job = define_asset_job(
    "contribution_metrics_job",
    selection="*",
    partitions_def=daily_partitions
)