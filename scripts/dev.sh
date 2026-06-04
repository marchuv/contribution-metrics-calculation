#!/bin/bash

# Development helper script
# Quick commands for local development

case "$1" in
    "setup")
        echo "Setting up local development environment..."
        # Install dbt dependencies
        dbt deps
        
        # Create local environment file if it doesn't exist
        if [ ! -f ".env" ]; then
            cp .env.example .env
            echo "Created .env file. Please update with your database credentials."
        fi
        
        echo "Setup complete!"
        ;;
        
    "run")
        echo "Running dbt models locally..."
        dbt run --target dev
        ;;
        
    "test")
        echo "Running dbt tests..."
        dbt test --target dev
        ;;
        
    "docs")
        echo "Generating and serving dbt docs..."
        dbt docs generate --target dev
        dbt docs serve --port 8080
        ;;
        
    "fresh")
        echo "Running fresh build (full refresh)..."
        dbt run --target dev --full-refresh
        ;;
        
    "compile")
        echo "Compiling dbt models..."
        dbt compile --target dev
        ;;
        
    *)
        echo "Usage: $0 {setup|run|test|docs|fresh|compile}"
        echo ""
        echo "Commands:"
        echo "  setup   - Set up local development environment"
        echo "  run     - Run dbt models"
        echo "  test    - Run dbt tests"
        echo "  docs    - Generate and serve dbt documentation"
        echo "  fresh   - Run models with full refresh"
        echo "  compile - Compile dbt models without running"
        exit 1
        ;;
esac