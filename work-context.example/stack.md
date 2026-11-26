# Technical Stack & Glossary (Local Only)

> Copy to `work-context/stack.md`. Gives agents instant technical grounding without repeating yourself.

## Platform & Cloud Infrastructure
- **Cloud Provider(s):** (e.g., AWS / GCP / Azure)
- **Compute & Orchestration:** (e.g., EKS/GKE, Ray, Slurm, Karpenter)
- **IaC & CI/CD:** (e.g., Terraform, ArgoCD, GitHub Actions)
- **Observability & Incident Tooling:** (e.g., Datadog, Prometheus/Grafana, OpenTelemetry, PagerDuty)

## MLOps & Data Stack
- **Data Warehouse / Lakehouse:** (e.g., Snowflake, BigQuery, Databricks, Iceberg)
- **Workflow Orchestration:** (e.g., Airflow, Dagster, Flyte, Kubeflow)
- **Feature Store / Vector DB:** (e.g., Feast, pgvector, Qdrant, Pinecone)
- **Experiment Tracking & Model Registry:** (e.g., MLflow, W&B, Vertex/SageMaker)
- **Model Serving & LLM Gateway:** (e.g., vLLM, Triton, KServe, LiteLLM, custom gateway)
- **Eval & Guardrails:** (e.g., internal harness, Langfuse, Braintrust, promptfoo)

## Known Technical Debt & Architectural Constraints
- e.g., GPU quota constraints in region X
- e.g., Legacy feature pipeline causes training-serving skew
- e.g., Strict PII/data residency rules for customer data

## Internal Acronyms & Terms
- `TERM`: definition
