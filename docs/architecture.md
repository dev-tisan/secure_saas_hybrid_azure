# Secure SaaS Platform with Hybrid Deployment (Azure)

## Overview
This repository demonstrates the design and implementation of a **secure, cloud-first B2B SaaS platform** with support for **hybrid deployments**, including regulated on-premise environments. The platform is designed to be operated by a **small engineering team (2–3 engineers)** while meeting security, compliance, and operational best practices.

The solution prioritizes:
- Infrastructure as Code
- Secure CI/CD pipelines
- Kubernetes-based portability
- Regulatory-friendly deployment controls

---

## High-Level Architecture
The platform runs primarily in **Microsoft Azure** using managed services and Kubernetes. Regulated customers deploy the same application on **customer-managed Kubernetes clusters** (on-premise).

Key components:
- Azure Kubernetes Service (AKS) for cloud workloads
- Azure Container Registry (ACR) for container images
- Terraform for infrastructure provisioning
- Helm for application deployment
- GitHub Actions for CI/CD

The same container image and Helm chart are used across all environments to ensure consistency and traceability.

---

## Infrastructure as Code (IaC)
Terraform is used to provision and manage cloud infrastructure.

### Provisioned Resources
- Resource Groups
- Virtual Network and Subnets
- Private AKS Cluster
- Azure Container Registry
- Azure Storage Account for Terraform remote state

### Design Decisions
- **Modular Terraform** to improve reuse and clarity
- **Separate dev and prod environments**, each as its own Terraform root module
- **Remote Terraform state** for collaboration and safety
- **Private AKS** to reduce attack surface
- **Explicit CIDR planning** to avoid network conflicts

Terraform code is kept in the same repository as application code to simplify operations for a small team. In larger organizations, infrastructure would typically be split into a separate repository.

---

## Application Deployment
The application is a minimal stateless web service packaged as a Docker container.

Deployment is handled using Helm:
- Cloud deployment uses AKS and Kubernetes services/ingress
- On-prem deployment disables cloud-specific features and uses NodePort

This ensures the application remains **cloud-agnostic** and portable.

---

## CI/CD Pipeline Design
CI/CD is implemented using GitHub Actions with **separation between build and deployment pipelines**.

### CI (Continuous Integration)
Triggered on pull requests:
- Build container image
- Scan for vulnerabilities
- Fail on critical security findings

### CD – Development
- Automatic deployment to the dev AKS cluster
- Enables rapid feedback

### CD – Production (Regulated)
- Manual trigger
- Requires approval via GitHub Environments
- Ensures separation of duties and auditability

### CD – On-Prem
- Manual trigger
- Uses customer-managed Kubernetes credentials
- No cloud access required

---

## Security and Compliance
Security is embedded by design:
- No long-lived credentials in CI/CD (OIDC-based auth)
- Environment isolation (dev, prod, on-prem)
- Immutable container artifacts
- Manual approval gates for regulated deployments
- Full audit trail via GitHub and Terraform state

The design aligns with common regulatory expectations such as ISO 27001, SOC 2, and GxP-style change control.

---

## Operability
The platform is intentionally simple:
- Declarative infrastructure
- Minimal manual steps
- Standard Kubernetes tooling
- Clear documentation

This makes it suitable for small teams without sacrificing security or correctness.

---

## Conclusion
This project demonstrates a realistic, secure, and maintainable SaaS platform that supports both cloud-native and regulated on-premise deployments. The focus is on correct design decisions, security, and operational clarity rather than over-engineering.
