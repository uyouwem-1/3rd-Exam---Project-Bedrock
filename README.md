PROJECT BEDROCK — AN ONLINE BOUTIQUE ON AMAZON EKS’

Student ID: `bar0260170` | Region: `us-east-1` | AWS Account: `858497607485`

Project Bedrock deploys the 11-microservice Online Boutique application onto Amazon EKS in `us-east-1` inside a dedicated VPC spanning two Availability Zones (`us-east-1a` and `us-east-1b`) with two public subnets, two private subnets, and a NAT Gateway for private outbound traffic. External HTTP traffic enters through an internet-facing Application Load Balancer (`boutique-ingress`) provisioned by the AWS Load Balancer Controller, routing to `frontend` pods by IP (`/_healthz`). Persistent cart state is stored in an unencrypted Amazon ElastiCache for Redis cluster whose connection string is retrieved from AWS Secrets Manager (`project-bedrock/cart-redis`), container images are hosted in Amazon ECR (`858497607485.dkr.ecr.us-east-1.amazonaws.com/project-bedrock`), cluster metrics and dashboards run via `kube-prometheus-stack` in `monitoring` (`evidence/grafana-boutique.png`), and CI/CD is automated through GitHub Actions using OIDC (`bedrock-github-actions`).

 PREREQUISITES

- 1) CLI Tools:
> Terraform (`>= 1.11.0`), 
> AWS CLI v2, `kubectl`, 
> `helm` (`v3+`), 
> Docker (`linux/amd64` build support), and 
.Git.
-2) AWS Access & IAM:
  - Administrative credentials configured for provisioning (`terraform/`) and cluster bootstrap.
  - Read-only developer IAM user `bedrock-dev-view` with `ReadOnlyAccess` and an EKS access entry (`AmazonEKSViewPolicy`, cluster scope).
  - GitHub OIDC identity provider (`token.actions.githubusercontent.com`) and role `bedrock-github-actions` (`AmazonEKSClusterAdminPolicy` EKS access entry) scoped to `repo:uyouwem-1/3rd-Exam---Project-Bedrock:*`.
 3) Kubernetes & Container Registry:
4) Access to Amazon ECR (`858497607485.dkr.ecr.us-east-1.amazonaws.com/project-bedrock`) and a `production` GitHub Environment configured with `uyouwem-1` as a required reviewer.

REHEARSAL ON THE AWS EMULATOR

Before provisioning live AWS infrastructure, validate Terraform syntax, formatting, and resource graphs locally against the AWS emulator:

```bash
cd terraform
terraform fmt -check -recursive
terraform init -backend=false
terraform validate
terraform plan -var-file="emulator.tfvars" -out=emulator.tfplan
ARCHITECTURAL DIAGRAM 

![Project Bedrock Architecture](architecture.png)
The architechtural diagram shows the various interconnectivity of the various components in the PROJECT BEDROCK.
