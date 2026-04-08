# Organization Controls — Cobalt Migration Accelerator

Pre-approved Terraform modules, CI/CD pipeline templates, and governance policies for cloud migrations.

## Structure

```
modules/          — Pre-approved Terraform modules per cloud
  aws/            — EKS, Aurora, ECR modules
  azure/          — AKS, PostgreSQL, ACR modules
  gcp/            — GKE, Cloud SQL modules

pipelines/        — CI/CD pipeline templates
  aws-codepipeline/    — AWS CodePipeline + CodeBuild
  azure-devops/        — Azure DevOps Pipelines
  gcp-cloudbuild/      — GCP Cloud Build

policies/         — OPA governance policies
  encryption.rego      — Encryption at rest required
  tagging.rego         — Mandatory resource tags
  networking.rego      — Network security rules
  sizing.rego          — Approved instance types
```

## Usage

The Cobalt Migration Accelerator reads these modules and policies to:
1. Map discovered workloads to pre-approved infrastructure modules
2. Generate `terraform.tfvars` (not raw Terraform — uses your modules)
3. Validate against OPA policies before deployment
4. Create PRs for platform team review
5. Trigger cloud-native CI/CD pipelines

## Deployment Options

Users can choose:
- **Direct Execution** — boto3/SDK calls (fastest, for demos/POCs)
- **Terraform** — Uses these org modules + PR review (enterprise)
- **Cloud-Native CI/CD** — CodePipeline / Azure DevOps / Cloud Build (production)
