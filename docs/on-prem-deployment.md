# On-Prem Deployment Guide (Regulated Customers)

## Overview
Regulated customers may be unable to run workloads in the public cloud. For these cases, the SaaS platform supports deployment on **customer-managed Kubernetes clusters**.

The same application artifacts are reused without modification.

---

## Reference Implementation
In this project, on-premise deployment is simulated using a local Kubernetes cluster. This demonstrates portability and hybrid readiness without requiring physical infrastructure.

Key characteristics:
- No dependency on cloud services
- No public ingress
- Customer-controlled cluster and credentials

---

## Deployment Differences from Cloud
| Aspect | Cloud | On-Prem |
|-----|------|--------|
Ingress | Enabled | Disabled |
Service Type | ClusterIP | NodePort |
Registry | ACR | Local / private |
Deployment Trigger | Automated | Manual |

---

## Regulatory Considerations
- Customer retains full control of infrastructure
- No cloud credentials required
- Manual deployment trigger
- Clear separation from SaaS cloud environment

This model aligns with regulatory expectations for data residency and operational control.

---

## Summary
By using Kubernetes and Helm, the SaaS platform remains portable and secure across cloud and on-prem environments, enabling hybrid deployment without increasing operational complexity.
