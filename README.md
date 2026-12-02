
# AWS Infrastructure Automation and CI/CD Pipeline Using Terraform and GitHub Actions

An AWS infrastructure automation project using Terraform, GitHub Actions, and AWS IAM OIDC authentication. The project provisions an EC2 web server running Nginx and validates infrastructure changes through an automated CI pipeline.

## Architecture

```text
Developer
    |
    | Push code to GitHub
    v
GitHub Repository
    |
    v
GitHub Actions CI Pipeline
    |
    +---- Terraform Format Check
    |
    +---- Terraform Validate
    |
    +---- AWS Authentication (OIDC)
    |
    +---- Terraform Plan
              |
              v
         AWS Account
              |
       +------+------+
       |             |
       v             v
   S3 Backend      EC2 Instance
   Remote State    Nginx Web Server
                       |
                       v
                  HTTP Traffic
```

## Technologies Used

- AWS EC2
- AWS S3
- AWS IAM
- AWS VPC
- AWS Security Groups
- Terraform
- Git and GitHub
- GitHub Actions
- OpenID Connect (OIDC)
- Nginx
- Ubuntu Linux

## Infrastructure

Terraform manages the following resources:

- EC2 instance running Ubuntu 24.04.
- Security group allowing HTTP traffic on port 80.
- Default VPC and subnet discovery through Terraform data sources.
- Nginx installation and startup using EC2 user data.

## Terraform Remote State

Terraform uses an S3 backend for remote state management.

Features:
- Remote state storage in Amazon S3.
- S3 bucket versioning enabled.
- Server-side encryption.
- S3 native state locking using `use_lockfile = true`.

The backend bucket is maintained separately from the application infrastructure managed by this Terraform configuration.

## CI Pipeline

GitHub Actions automates Terraform validation and planning.

### Terraform Validation

Runs on pushes and pull requests to the main branch.

- Checkout repository.
- Set up Terraform.
- Check Terraform formatting.
- Initialize Terraform without the backend.
- Validate Terraform configuration.

### Terraform Plan

Runs on pushes to the main branch.

- Authenticate to AWS using GitHub OIDC.
- Assume an IAM role without storing long-lived AWS access keys.
- Initialize the Terraform S3 backend.
- Execute Terraform plan.
- Check proposed infrastructure changes.

No automatic Terraform apply is configured.

## Security

- GitHub Actions uses AWS IAM OIDC authentication.
- No long-lived AWS access keys are stored in GitHub.
- IAM permissions are scoped to the Terraform backend and required EC2 read operations for the plan workflow.
- Terraform state files and sensitive variable files are excluded through `.gitignore`.

## Repository Structure

```text
aws-devops-project/
├── .github/
│   └── workflows/
│       └── terraform.yml
├── terraform/
│   ├── provider.tf
│   ├── main.tf
│   ├── ec2.tf
│   ├── variables.tf
│   ├── outputs.tf
│   ├── ec2-outputs.tf
│   └── .terraform.lock.hcl
├── .gitignore
└── README.md
```

## Deployment Verification

The EC2 web server was verified using:

```bash
curl -I http://EC2_PUBLIC_IP
```

Expected response:

```text
HTTP/1.1 200 OK
Server: nginx
```

## Future Improvements

- Add a controlled Terraform deployment stage with approval.
- Improve monitoring and logging.
- Add automated infrastructure security scanning.
- Improve CI dependency and action-version maintenance.

## Author
Mohammed Thareef R

AWS DevOps Learning Project
