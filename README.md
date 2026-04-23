# Private Data Platform Infrastructure (sanitized sample)

## Overview

This repository is a **sanitized private portfolio version** of a Terraform-based cloud data platform.

It preserves the **technical structure and engineering approach** while removing:

- organization names
- real project IDs
- real bucket, dataset, and workflow names
- user emails and principals
- metadata exports containing deployment identifiers
- source-system names that could reveal business context

The repository is useful for showing:

- modular Terraform structure
- remote state layout
- service accounts and IAM wiring
- event-driven pipeline orchestration pattern
- separation of infrastructure from workflow logic

---

## Included Components

Terraform in this repository manages a generic version of:

- object storage landing bucket
- data warehouse datasets
- event triggers
- service accounts
- project IAM bindings
- remote backend configuration

Workflow source files are kept in the repository as **sanitized examples** for architectural reference.

Metadata exports and IAM policy exports have been converted into placeholders so the folder structure remains understandable without exposing deployment details.

---

## Example Deployment Values

These values are placeholders only:

- **Project ID:** `example-data-platform-dev`
- **Primary Region:** `us-central1`
- **Warehouse Location:** `US`

---

## Repository Structure

```text
private-data-platform-infra/
├── environments/
│   └── dev/
│       ├── backend.tf
│       ├── main.tf
│       ├── providers.tf
│       ├── terraform.tfvars
│       ├── variables.tf
│       ├── .terraform.lock.hcl
│       ├── primary-data-pipeline-meta.json
│       └── secondary-data-pipeline-meta.json
├── modules/
│   ├── bigquery_dataset/
│   ├── eventarc_trigger/
│   ├── gcs_bucket/
│   ├── project_iam_member/
│   ├── service_account/
│   └── workflow/
├── workflows/
│   ├── primary-data-pipeline.yaml
│   ├── secondary-data-pipeline.yaml
│   └── iam-policy.json
├── .gitignore
└── README.md
```

---

## What Was Sanitized

The following categories were removed or generalized:

- organization and product names
- environment-specific identifiers
- email addresses and IAM principals
- source-system labels
- trigger names and workflow names
- backend state bucket details
- metadata snapshots tied to the original deployment

---

## How To Use This Version

Use this repository as a **private reference** or as the basis for a **public portfolio clone**.

Before using it in a real environment, replace the placeholder values in:

- `environments/dev/backend.tf`
- `environments/dev/providers.tf`
- `environments/dev/terraform.tfvars`
- `environments/dev/main.tf`
- `workflows/*.yaml`

Then run the normal Terraform flow:

```bash
cd environments/dev
terraform init
terraform plan
terraform apply
```

---

## Recommended Profile / Portfolio Framing

Instead of sharing the original company implementation, describe it at a high level:

- built a modular Terraform-based cloud data platform
- implemented event-driven ingestion and orchestration
- managed IAM, service accounts, storage, and warehouse resources
- supported curated and analytics-ready data layers
- separated infrastructure code from orchestration definitions

This keeps the accomplishment visible without exposing sensitive internal details.
