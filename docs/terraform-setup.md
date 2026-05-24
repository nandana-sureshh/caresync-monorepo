# Terraform Infrastructure Setup

## Overview

The Terraform infra repo creates all AWS resources. This repo (caresync) only deploys workloads.

## What Terraform Creates

| Resource | Purpose |
|---|---|
| VPC | Isolated network |
| Public subnets (x2) | ALB, NAT Gateway |
| Private subnets (x2) | EKS worker nodes |
| Private DB subnets (x2) | MongoDB EC2 — NO internet access |
| NAT Gateway | Private subnet outbound traffic |
| EKS Cluster | Kubernetes control plane |
| EKS Node Group | EC2 worker nodes |
| IAM Roles | EKS, node group, ALB Controller |
| OIDC Provider | Required for ALB Controller IRSA |
| MongoDB EC2 | Database in private DB subnet |
| MongoDB Security Group | Port 27017 from EKS node SG ONLY |

## MongoDB Security

MongoDB EC2 is in private-db-subnet with NO public IP.
Only the EKS worker node security group can reach port 27017.
No SSH from internet — use AWS SSM Session Manager.

## Apply Terraform

```bash
aws configure   # Enter credentials, region (e.g. ap-south-1), json output
cd terraform-infra-repo
terraform init
terraform plan
terraform apply
terraform output   # Note: eks_cluster_name, mongodb_private_ip, alb_controller_role_arn
```

## After Apply — Update caresync Config

Copy mongodb_private_ip into helm/caresync-config/values.yaml:

```yaml
config:
  authMongoUri: "mongodb://10.0.x.x:27017/authdb"
```

Then proceed to cluster-setup.md.
