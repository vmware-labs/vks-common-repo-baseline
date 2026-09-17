# config/

Kubernetes deployment manifests (Kustomize-style). Baseline provides the standard subdirectories;
variants populate them.

- `crd/` — CustomResourceDefinitions
- `rbac/` — Roles, RoleBindings, ServiceAccounts
- `manager/` — controller/workload Deployment and config
- `samples/` — example CRs / usage manifests
