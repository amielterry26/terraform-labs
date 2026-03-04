# terraform-labs

Practical Terraform labs focused on **enterprise infrastructure patterns** across **Azure and AWS**.

These labs are intentionally small, readable, and interview-ready:
- clean file separation (`providers.tf`, `vars.tf`, `outputs.tf`, etc.)
- safe defaults
- clear run instructions
- minimal dependencies

> Portfolio note: configuration is sanitized and uses placeholder values where appropriate.

---

## Labs

### Azure

#### `azure/01-secure-vm-network/`
**Purpose:** Build a secure baseline Azure VM environment:
- Resource Group
- VNet + Subnet
- Public IP + NIC
- NSG restricted to your current public IP
- Linux VM with SSH key auth

**Why this matters:** This mirrors real “systems engineer” work: network boundaries + controlled access + provisioning.  
(Modeled after a clean, production-ish Terraform layout: `providers.tf`, `vars.tf`, `vm.tf`, etc.)  [oai_citation:4‡GitHub](https://github.com/valejojohnson/azure-build)

#### `azure/02-keyvault-rbac-diagnostics/`
**Purpose:** Provision Key Vault + RBAC role assignment + diagnostics/logging primitives.
**Why this matters:** Enterprise organizations care about secrets + access governance + auditability.

---

### AWS

#### `aws/01-vpc-ssm-ops-box/`
**Purpose:** Provision an ops-friendly baseline:
- VPC + Subnets
- Security Group
- EC2 instance managed via **SSM** (no inbound SSH required)
  **Why this matters:** Secure operational access and “no SSH” patterns are common in enterprise environments.

#### (Optional) `aws/02-cloudfront-s3-edge/`
**Purpose:** CloudFront + S3 lab (edge delivery / caching).  
Use as a supporting lab if relevant to the job.

---

## How to Run

### Prereqs
- Terraform installed
- Cloud CLI authenticated:
    - Azure: `az login`
    - AWS: `aws configure` / SSO auth

### Standard workflow
```bash
terraform fmt -recursive
terraform init
terraform validate
terraform plan
terraform apply