# Airflow DAG for Contribution Metrics Pipeline
# This file provides a template for orchestrating the dbt models with Airflow

from datetime import datetime, timedelta
from airflow import DAG
from airflow.operators.bash_operator import BashOperator
from airflow.operators.dummy_operator import DummyOperator

# Default arguments for the DAG
default_args = {
    'owner': 'data-team',
    'depends_on_past': False,
    'start_date': datetime(2024, 1, 1),
    'email_on_failure': True,
    'email_on_retry': False,
    'retries': 1,
    'retry_delay': timedelta(minutes=5)
}

# Define the DAG
dag = DAG(
    'contribution_metrics_pipeline',
    default_args=default_args,
    description='Pipeline for calculating contribution metrics from order line items',
    schedule_interval='@daily',  # Run daily
    catchup=False,
    tags=['dbt', 'contribution-metrics', 'analytics']
)

# Tasks
start_task = DummyOperator(
    task_id='start_pipeline',
    dag=dag
)

# dbt run - staging models
run_staging = BashOperator(
    task_id='run_staging_models',
    bash_command='cd /path/to/contribution-metrics-calculation && dbt run --models staging',
    dag=dag
)

# dbt run - intermediate models
run_intermediate = BashOperator(
    task_id='run_intermediate_models',
    bash_command='cd /path/to/contribution-metrics-calculation && dbt run --models intermediate',
    dag=dag
)

# dbt run - mart models
run_marts = BashOperator(
    task_id='run_mart_models',
    bash_command='cd /path/to/contribution-metrics-calculation && dbt run --models marts',
    dag=dag
)

# dbt test
run_tests = BashOperator(
    task_id='run_dbt_tests',
    bash_command='cd /path/to/contribution-metrics-calculation && dbt test',
    dag=dag
)

end_task = DummyOperator(
    task_id='end_pipeline',
    dag=dag
)

# Task dependencies
start_task >> run_staging >> run_intermediate >> run_marts >> run_tests >> end_task