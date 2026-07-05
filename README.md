# Terraform GCP Platform Starter

This project is a beginner-friendly Terraform starter for Google Cloud Platform. It creates a small production-style foundation with:

- a VPC network and subnet
- a service account for automation
- basic IAM permissions
- a storage bucket for artifacts
- core GCP APIs enabled automatically

## Before you begin

You will need:

- a Google Cloud account
- a Google Cloud project
- a billing account linked to that project
- Terraform installed on your machine
- the Google Cloud CLI installed (recommended)

## Step 1: Get access in the Google Cloud Console

1. Open the Google Cloud Console.
2. Sign in with your Google account.
3. Create a new project or choose an existing one.
4. Make sure the project has a billing account attached.
5. In the console, go to IAM & Admin and confirm that your account has a role such as:
   - Project Editor, or
   - Owner
6. If you do not see the needed permissions, ask an administrator to grant them.

## Step 2: Install the required tools

If you do not already have them installed:

- Install Terraform: https://developer.hashicorp.com/terraform/install
- Install the Google Cloud CLI: https://cloud.google.com/sdk/docs/install

Verify the installation:

```bash
terraform version
gcloud version
```

## Step 3: Sign in to Google Cloud

Run the following commands:

```bash
gcloud auth login
gcloud auth application-default login
gcloud config set project YOUR_PROJECT_ID
```

Replace YOUR_PROJECT_ID with your actual Google Cloud project ID.

## Step 4: Create your Terraform variable file

Copy the example file and edit it:

```bash
cp terraform.tfvars.example terraform.tfvars
```

Update the values in terraform.tfvars with your real project details, such as:

- project_id
- region
- zone
- environment
- service_account_id

## Step 5: Initialize and apply the infrastructure

Run these commands:

```bash
terraform init
terraform plan -var-file=terraform.tfvars
terraform apply -var-file=terraform.tfvars
```

Terraform will create the resources defined in this starter.

## Step 6: Clean up later

When you no longer need the environment, remove it with:

```bash
terraform destroy -var-file=terraform.tfvars
```

## Beginner tips

- Start with a test project before using this in production.
- Review IAM roles carefully to avoid granting too much access.
- For real production use, consider storing Terraform state in Google Cloud Storage with locking.
- Keep secrets out of source files; use environment variables or Secret Manager when possible.
