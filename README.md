# Contribution Metrics Calculation

A dbt-based data transformation project for calculating contribution metrics from order line items data. This repository provides a scalable, maintainable solution for analyzing customer contribution patterns and business performance metrics.

## 🏗️ Project Structure

```
contribution-metrics-calculation/
├── dbt_project.yml              # dbt project configuration
├── profiles.yml                 # Database connection profiles
├── .env.example                 # Environment variables template
│
├── models/                      # dbt models
│   ├── staging/                 # Raw data staging and cleaning
│   │   ├── sources.yml         # Source table definitions
│   │   └── stg_order_line_items.sql
│   ├── intermediate/            # Business logic transformations
│   │   └── int_customer_contribution_metrics.sql
│   └── marts/                   # Final analytical models
│       └── contribution_metrics/
│           └── contribution_metrics_summary.sql
│
├── orchestration/               # Pipeline orchestration
│   ├── airflow_dag.py          # Airflow DAG definition
│   └── dagster_pipeline.py     # Dagster pipeline definition
│
├── scripts/                     # Utility scripts
│   ├── deploy.sh               # Deployment script
│   └── dev.sh                  # Development helper script
│
├── macros/                      # Custom dbt macros
├── tests/                       # Custom data tests
├── seeds/                       # Static reference data
├── snapshots/                   # SCD Type 2 snapshots
└── analyses/                    # Ad-hoc analysis queries
```

## 🚀 Quick Start

### Prerequisites

- Python 3.8+
- dbt-core
- Database adapter (dbt-postgres, dbt-snowflake, etc.)
- Git

### Setup

1. **Clone the repository:**
   ```bash
   git clone https://github.com/marchuv/contribution-metrics-calculation.git
   cd contribution-metrics-calculation
   ```

2. **Install dependencies:**
   ```bash
   pip install dbt-core dbt-postgres  # or your database adapter
   ```

3. **Set up environment:**
   ```bash
   ./scripts/dev.sh setup
   ```

4. **Configure database connection:**
   - Copy `.env.example` to `.env`
   - Update database credentials in `.env`
   - Modify `profiles.yml` if using a different database type

5. **Run the pipeline:**
   ```bash
   ./scripts/dev.sh run
   ```

## 📊 Data Models

### Staging Layer
- **`stg_order_line_items`**: Cleaned and standardized order line items data with basic transformations

### Intermediate Layer
- **`int_customer_contribution_metrics`**: Customer-level aggregations and metrics calculations

### Mart Layer
- **`contribution_metrics_summary`**: Final analytical model with contribution tiers, percentiles, and business metrics

## 🔧 Configuration

### Source Data
The project is configured to work with the source table:
- Database: `public_edw`
- Schema: `business_mart_live`
- Table: `order_line_items`

Update the variables in `dbt_project.yml` to match your source configuration.

### Environment Variables
Key environment variables (see `.env.example`):
- `DBT_USER`, `DBT_PASSWORD`, `DBT_DATABASE`: Database connection
- `SOURCE_DATABASE`, `SOURCE_SCHEMA`, `SOURCE_TABLE`: Source table location

## 🔄 Orchestration

The project includes templates for two orchestration platforms:

### Airflow
- DAG file: `orchestration/airflow_dag.py`
- Scheduled to run daily with proper dependency management
- Includes testing and error handling

### Dagster
- Pipeline file: `orchestration/dagster_pipeline.py`
- Asset-based approach with daily partitioning
- Integrated with dbt asset management

## 📈 Metrics Calculated

The pipeline calculates various contribution metrics:

- **Revenue Metrics**: Total revenue, average order value, revenue percentiles
- **Volume Metrics**: Order count, line item count, product quantities
- **Engagement Metrics**: Product diversity, order frequency
- **Time-based Metrics**: Customer lifetime, activity periods
- **Contribution Tiers**: High/Medium/Low/Minimal classification
- **Customer Status**: Active/Inactive segmentation

## 🧪 Testing

Run dbt tests to validate data quality:

```bash
# Run all tests
./scripts/dev.sh test

# Run specific test types
dbt test --select source:*          # Source tests
dbt test --select staging          # Staging model tests
dbt test --select marts            # Mart model tests
```

## 📚 Documentation

Generate and view dbt documentation:

```bash
./scripts/dev.sh docs
```

This will generate documentation and serve it on `http://localhost:8080`

## 🚀 Deployment

Deploy to different environments:

```bash
# Deploy to development
./scripts/deploy.sh dev

# Deploy to production
./scripts/deploy.sh prod
```

## 🔒 Security & Best Practices

- Use environment variables for all sensitive information
- Never commit `.env` files or credentials
- Implement proper access controls at the database level
- Regular backup of transformation logic and documentation
- Use dbt's built-in testing for data quality assurance

## 🤝 Contributing

1. Create feature branch from `main`
2. Make changes following dbt style guide
3. Add/update tests as necessary
4. Update documentation
5. Submit pull request

## 📝 Development Notes

- All SQL follows dbt best practices with CTE-based structure
- Models are materialized appropriately (views for staging, tables for marts)
- Comprehensive testing at source and model levels
- Environment-specific configurations for dev/prod deployment

## 🐛 Troubleshooting

Common issues and solutions:

1. **Connection Error**: Check database credentials in `.env` and `profiles.yml`
2. **Source Table Not Found**: Verify source configuration in `models/staging/sources.yml`
3. **Permission Denied**: Ensure database user has necessary read/write permissions
4. **Model Compilation Error**: Run `dbt compile` to identify syntax issues

## 📞 Support

For questions or issues:
1. Check the dbt documentation
2. Review the troubleshooting section
3. Create an issue in this repository
4. Contact the data team

---

**Last Updated**: June 2026  
**dbt Version**: 1.0+  
**Maintained By**: Data Engineering Team