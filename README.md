# Healthcare Claims Analytics Pipeline

An end-to-end healthcare claims analytics project demonstrating modern analytics engineering using **Google BigQuery** and **dbt Core**.

This project transforms raw healthcare claims data into a dimensional data warehouse, applies automated data quality testing, and produces analytics-ready models for reporting and business intelligence.

---

## Project Overview

Healthcare organizations rely on claims data to monitor utilization, costs, provider performance, and operational efficiency. This project demonstrates how raw healthcare claims data can be transformed into a clean, analytics-ready warehouse using industry-standard data engineering practices.

The pipeline follows a layered architecture:

- Raw ingestion into Google BigQuery
- Data cleansing and standardization with dbt staging models
- Dimensional modeling (Fact & Dimension tables)
- Business-ready analytics models
- Automated data quality testing
- Auto-generated project documentation

---

# Technology Stack

| Technology | Purpose |
|------------|---------|
| Google BigQuery | Cloud Data Warehouse |
| dbt Core | Data Transformation |
| SQL | Data Modeling |
| Git & GitHub | Version Control |
| YAML | Documentation & Data Tests |

---

# Dataset

The sample healthcare claims dataset contains approximately **4,500 records** with **17 columns**, including:

- ClaimID
- PatientID
- ProviderID
- ClaimAmount
- ClaimDate
- DiagnosisCode
- ProcedureCode
- PatientAge
- PatientGender
- ProviderSpecialty
- ClaimStatus
- PatientIncome
- PatientMaritalStatus
- PatientEmploymentStatus
- ProviderLocation
- ClaimType
- ClaimSubmissionMethod

---

# Project Architecture

```
                Raw Data
                   │
                   ▼
            healthcare_analytics.raw_data
                   │
                   ▼
              stg_claims
                   │
        ┌──────────┴──────────┐
        ▼                     ▼
   dim_patient          dim_provider
        │                     │
        └──────────┬──────────┘
                   ▼
              fact_claims
                   │
        ┌──────────┼──────────┐
        ▼          ▼          ▼
claim_status   provider   high_cost
_summary       _summary     _claims
```

---

# Project Structure

```
healthcare-claims-analytics/
│
├── README.md
│
└── healthcare_claims_analytics/
    ├── dbt_project.yml
    ├── models/
    │
    ├── staging/
    │   ├── stg_claims.sql
    │   └── schema.yml
    │
    ├── marts/
    │   ├── dim_patient.sql
    │   ├── dim_provider.sql
    │   ├── fact_claims.sql
    │   ├── schema.yml
    │   │
    │   └── analytics/
    │       ├── claim_status_summary.sql
    │       ├── provider_claim_summary.sql
    │       └── high_cost_claims.sql
    │
    ├── macros/
    ├── tests/
    ├── seeds/
    └── snapshots/
```

---

# Data Models

## Staging Layer

### stg_claims

The staging model standardizes the raw healthcare claims dataset by:

- Renaming columns using consistent naming conventions
- Applying appropriate data types
- Preparing data for downstream dimensional modeling

---

## Dimension Tables

### dim_patient

Stores patient demographic information.

**Attributes**

- Patient ID
- Age
- Gender
- Income
- Marital Status
- Employment Status

---

### dim_provider

Stores provider reference information.

**Attributes**

- Provider ID
- Specialty
- Location

---

## Fact Table

### fact_claims

**Grain**

One row represents one healthcare claim.

Contains:

- Claim ID
- Patient ID
- Provider ID
- Claim Date
- Diagnosis Code
- Procedure Code
- Claim Amount
- Claim Status
- Claim Type
- Claim Submission Method

---

# Analytics Models

### claim_status_summary

Aggregates claims by status to monitor operational performance.

Example metrics:

- Claim Count
- Total Claim Amount
- Average Claim Amount

---

### provider_claim_summary

Aggregates provider-level claim activity.

Example metrics:

- Total Claims
- Total Claim Amount
- Average Claim Amount

---

### high_cost_claims

Identifies claims exceeding a specified cost threshold for utilization and financial analysis.

---

# Data Quality Testing

dbt tests are implemented to ensure data integrity throughout the pipeline.

### Tests Included

### Uniqueness

- Claim ID
- Patient ID
- Provider ID

### Completeness

- Required Claim IDs
- Required Patient IDs
- Required Provider IDs
- Required Claim Amounts

### Referential Integrity

Validated relationships between:

- fact_claims → dim_patient
- fact_claims → dim_provider

### Current Test Results

```
13 Tests
13 Passed
0 Failed
```

---

# Documentation

Project documentation is generated automatically using:

```
dbt docs generate
dbt docs serve
```

The generated documentation includes:

- Model lineage
- Column descriptions
- Data tests
- Dependencies
- Source definitions

---

# Key Skills Demonstrated

- Analytics Engineering
- Data Warehousing
- Dimensional Modeling
- SQL Development
- Google BigQuery
- dbt Core
- Data Quality Testing
- Data Documentation
- Git Version Control

---

# Future Enhancements

Potential improvements include:

- Incremental model materialization
- CI/CD with GitHub Actions
- dbt Cloud deployment
- Additional healthcare KPIs
- Dashboard development using Looker Studio or Power BI
- Data freshness monitoring
- Source freshness tests

---

# Author

**Brittany**

Data Engineer | Analytics Engineer

```
