# Dataflow CSV to BigQuery Pipeline

## Overview

This project provisions and runs a **Google Cloud Dataflow** job that migrates CSV files stored in **Google Cloud Storage (GCS)** into a **BigQuery** table. The pipeline is executed via the `gcloud` CLI and runs under a dedicated **service account**, making it suitable for automated or CI/CD-driven deployments.

The solution uses the **Text Files on Cloud Storage to BigQuery** Dataflow template with a JavaScript-based transformation step to:

* Drop CSV headers
* Parse fields
* Enforce a predefined BigQuery schema

---

## Architecture

```
GCS (CSV files)
   ↓
Dataflow Template (JavaScript transform)
   ↓
BigQuery Table
```

---

## Repository Structure

```
.
├── run-dataflow.sh        # CLI script to launch the Dataflow job
├── cars.csv               # Sample input CSV file
├── dataflow.json          # BigQuery table schema definition
├── transform.js           # JavaScript transform used by Dataflow
└── README.md              # Project documentation
```

---

## Prerequisites

* Google Cloud Project with billing enabled
* Enabled APIs:

  * Dataflow API
  * BigQuery API
  * Cloud Storage API
* `gcloud` CLI installed and authenticated
* A service account with, at minimum:

  * Dataflow Admin
  * BigQuery Data Editor
  * Storage Object Admin

---

## Input Data

### CSV Format

The pipeline expects CSV files with the following column order:

```
age,gender,miles,debt,income,sales
```

The header row is automatically dropped during processing.

---

## BigQuery Schema

The destination BigQuery table schema is defined in `dataflow.json` and includes:

| Field  | Type    | Mode     |
| ------ | ------- | -------- |
| age    | INTEGER | REQUIRED |
| gender | INTEGER | NULLABLE |
| miles  | INTEGER | NULLABLE |
| debt   | INTEGER | NULLABLE |
| income | INTEGER | NULLABLE |
| sales  | INTEGER | NULLABLE |

---

## Transformation Logic

The `transform.js` file contains the JavaScript function executed by Dataflow:

* Skips the CSV header row
* Splits each line by comma
* Casts values to integers
* Emits JSON records compatible with the BigQuery schema

This function is referenced directly from GCS when the Dataflow job runs.

---

## Running the Dataflow Job

1. Upload required assets to GCS:

   * CSV input files
   * `transform.js`
   * `dataflow.json`

2. Update placeholders in `run-dataflow.sh`:

   * `<PROJECT_ID>`
   * `<REGION>`
   * `<BUCKET>`
   * `<DATASET>`
   * `<TABLE>`
   * `<SERVICE_ACCOUNT_EMAIL>`

3. Execute the script:

```bash
bash run-dataflow.sh
```

This command launches a Dataflow job that reads all matching CSV files from GCS and loads the transformed data into BigQuery.