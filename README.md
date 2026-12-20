# terraform-infra

Terraform configuration for the DevOps platform's Azure infrastructure.

## Current step

The root module defines an Azure resource group, Basic Azure Container Registry,
and a non-production AKS cluster with permission to pull images from the
registry. The cluster uses two nodes in Sweden Central by default; the resource
group and registry use the separately configured `location`. Review costs
before applying changes: compute, disks, networking, registry, and storage can
incur charges.

Terraform state uses an Azure Storage container bootstrapped separately from
the infrastructure it tracks. The state storage account is in North Europe;
the platform resource group is configured separately. Storage incurs charges.
State can contain sensitive data; do not commit state files or grant unnecessary
access to the storage account.

## Initialize and validate

Install Terraform and Azure CLI, sign in with `az login`, and select the intended
subscription with `az account set`. The signed-in identity needs access to the
state container. Then run:

```powershell
terraform init
terraform fmt -check
terraform validate
```

Formatting and validation themselves do not require Azure credentials, but
initializing the remote backend does. Planning and applying also require
appropriate Azure permissions and an `acr_name` value; registry names must be
globally unique.

## Stop and start the cluster

When not using the cluster, stop it to avoid node compute charges:

```powershell
az aks stop --resource-group rg-devops-platform --name aks-devops-platform
az aks start --resource-group rg-devops-platform --name aks-devops-platform
```

Stopping the cluster does not eliminate all charges: disks, networking,
registry, and state storage can still incur costs. Check the cluster's power
state in Azure after stopping it.