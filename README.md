# Highly-Available 3-Tier Web Architecture on AWS (Architecture + Terraform)

A reference architecture and Terraform implementation of a **production-shaped,
highly-available 3-tier web application** on AWS — the classic VPC design every
Solutions Architect should know. Internet-facing load balancer, auto-scaling web
servers in private subnets, and a Multi-AZ database, all spread across two
Availability Zones for resilience.

> **Note on scope:** Infrastructure-as-Code **design artefact** — correct and
> deployable, validated with Checkov static analysis, but **not deployed to a
> live billed AWS account**. It demonstrates VPC networking, high availability,
> and IaC skills.

---

## Architecture

![Architecture](diagrams/architecture.svg)

Three tiers, each isolated in its own subnets, across **2 Availability Zones**:

1. **Public tier** — an internet-facing **Application Load Balancer** and **NAT
   Gateways** (one per AZ).
2. **App tier (private)** — **EC2** web servers in an **Auto Scaling Group**, with
   no public IPs; reachable only from the load balancer.
3. **Data tier (private/isolated)** — a **Multi-AZ RDS MySQL** database, reachable
   only from the app tier.

## AWS services used and why

| Service | Role | Why |
|---|---|---|
| **VPC + subnets** | Network isolation | Public/private/isolated tiers across 2 AZs |
| **Internet & NAT Gateways** | Connectivity | Inbound to ALB; outbound-only for private instances |
| **Application Load Balancer** | Traffic distribution | Spreads load across healthy instances in both AZs |
| **EC2 + Auto Scaling Group** | Compute | Scales 2→4 instances on CPU; self-heals unhealthy hosts |
| **RDS MySQL (Multi-AZ)** | Database | Managed DB with automatic standby failover |
| **Security Groups** | Firewalling | Tiered: ALB → app → db, each only accepts the tier above |

## Well-Architected design choices

- **Reliability / HA:** resources span two AZs; ALB health checks; ASG replaces
  unhealthy instances; RDS Multi-AZ automatic failover.
- **Security:** web servers and database have **no public access**; tiered
  security groups enforce least-network-privilege; **IMDSv2 required** on EC2;
  RDS storage encrypted; ALB drops invalid headers.
- **Scalability:** target-tracking auto scaling on average CPU (60%).
- **Operational excellence:** entire network + compute + data defined as code.

## Validation

Scanned with **Checkov**: **51 checks passed**, covering the security
fundamentals (no public DB, encrypted storage, IMDSv2, tiered SGs, HA). Remaining
findings are enterprise hardening extras (WAF, deletion protection, enhanced
monitoring, secrets-manager-managed credentials) listed in the roadmap below.

## Repository structure

```
aws2-vpc-3tier/
├── README.md
├── terraform/
│   ├── main.tf          # VPC, subnets, NAT, ALB, ASG, RDS, security groups
│   ├── variables.tf
│   └── outputs.tf
└── diagrams/
    └── architecture.svg
```

## How it would deploy (reference)

```bash
cd terraform
terraform init
export TF_VAR_db_password='a-strong-password'   # never hard-code real secrets
terraform plan
terraform apply
```

## Production roadmap

- Manage the DB credential in **AWS Secrets Manager** (rotate automatically)
- Add **AWS WAF** to the ALB and HTTPS listener with an **ACM** certificate
- Enable **RDS deletion protection**, automated backups, enhanced monitoring
- VPC flow logs + CloudWatch alarms; bastion/SSM for admin access
- CI/CD with `terraform plan` on pull requests

## Skills demonstrated

AWS VPC networking (subnets, route tables, IGW/NAT) · high availability across
AZs · Application Load Balancing · EC2 Auto Scaling · Multi-AZ RDS · tiered
security-group design · Terraform (Infrastructure as Code) · AWS Well-Architected
principles · IaC security scanning (Checkov).
