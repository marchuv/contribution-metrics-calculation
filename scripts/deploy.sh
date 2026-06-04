#!/bin/bash

# Deployment script for contribution metrics pipeline
# This script handles deployment to different environments

set -e  # Exit on any error

ENVIRONMENT=${1:-dev}
echo "Deploying contribution metrics pipeline to: $ENVIRONMENT"

# Load environment variables
if [ -f ".env.$ENVIRONMENT" ]; then
    export $(cat .env.$ENVIRONMENT | xargs)
    echo "Loaded environment variables for $ENVIRONMENT"
else
    echo "Warning: .env.$ENVIRONMENT file not found"
fi

# Install dbt dependencies
echo "Installing dbt dependencies..."
dbt deps

# Run dbt debug to validate connection
echo "Validating dbt connection..."
dbt debug --target $ENVIRONMENT

# Generate dbt documentation
echo "Generating dbt documentation..."
dbt docs generate --target $ENVIRONMENT

# Run dbt models
echo "Running dbt models..."
dbt run --target $ENVIRONMENT

# Run dbt tests
echo "Running dbt tests..."
dbt test --target $ENVIRONMENT

echo "Deployment completed successfully for environment: $ENVIRONMENT"
echo "dbt documentation is available at: ./target/index.html"