# Automation with Terraform Project
## Overview
This project provides learners with a real-world challenging scenario of codifying infrastructure 
and provisioning it in the Azure cloud. The assignment challenges them to apply their Terraform and 
Microsoft Azure knowledge and skills gained from the course to build a highly available, scalable, 
and secure infrastructure using a variety of Azure services, resources, and features across multiple 
availability zones.

## Objectives
The goal of this project was to design and deploy a multi-tier Azure infrastructure using Terraform with a modular, reusable structure. Specifically, the project required:

Provisioning Azure resources across eight child modules
Wiring all modules through a root module (project01-n01760616)
Returning key values from child modules to the root via outputs
Displaying deployment results on successful terraform apply
Applying course concepts: availability sets, NSGs, extensions, load balancing, and managed database services

## Module Implementation
### Phase 1: Development
Task 1
- Resource Group (rgroup-n01760616)
- Resource: azurerm_resource_group → n01760616-RG
- Output to root: resource_group_name

Task 2 
- Networking (network-n01760616)
- Resources: VNet (n01760616-VNET), subnet (n01760616-SUBNET), NSG (n01760616-NSG)
- NSG inbound rules: TCP 22, 3389, 5985, 80
- NSG associated with the subnet
- Outputs to root: virtual_network_name, subnet_name; subnet_id used by VM modules

Task 3 
- Common Services (common-n01760616)
- Resources:
  - Log Analytics workspace (n01760616-LAW)
  - Recovery Services vault (n01760616-RSV)
  - Storage account (n01760616sa, Standard LRS) — separate from Terraform backend storage
- Outputs to root: LAW, RSV, and storage account names; blob endpoint and LAW ID used by VMs

Task 4 
- Linux VMs (vmlinux-n01760616)
- 3× CentOS 8.2 VMs via for_each: n01760616-u-vm1, vm2, vm3
- Availability set: n01760616-u-avs
- Public IPs with unique DNS labels
- Boot diagnostics from common storage account
- Extensions: Network Watcher Agent, Azure Monitor Linux Agent (linked to LAW)
- Provisioner: null_resource remote-exec runs /usr/bin/hostname on each VM
- Outputs to root: hostnames, domain names, private/public IPs; linux_nic_ids for load balancer

Task 5
- Windows VM (vmwindows-n01760616)
- 1× Windows Server 2016 VM via count: n01760616-w-vm1
- Availability set: n01760616-w-avs
- Public IP with DNS label, boot diagnostics
- Extension: IaaS Antimalware
- Outputs to root: hostname, domain name, private/public IP

Task 6
- Data Disks (datadisk-n01760616)
- 4 × 10 GB Premium_LRS managed disks
- Attachments: 
  - datadisk1–3 (Linux VMs)
  - datadisk4 (Windows VM)
- azurerm v4 fix: caching = "None" on disk attachments

Task 7
- Load Balancer (loadbalancer-n01760616)
- Public Standard Load Balancer: n01760616-LB
- Frontend: static public IP (n01760616-LB-pip)
- Backend pool: all 3 Linux VM NICs (Windows VM excluded)
- Health probe: TCP port 80
- Rule: frontend 80 → backend 80
- Output to root: load_balancer_name

Task 8
- Database (database-n01760616)
- PostgreSQL Flexible Server: n01760616-pg-flex
- SKU: B_Standard_B1ms (Burstable)
- Database: n01760616db
- Output to root: database_instance_name

Task 9
- Root module (project-n01760616)
- Defined all child modules and passes
- Displays on the screen the outputs received from child modules on a successful deployment

## Deployment Process
- Run **terraform init** - passed
- Run **terraform fmt** - passed
- Run **terraform validate** - passed
- Run **terraform plan** - passed
- Run **terraform apply -auto-approve** - passed
- Run **terraform state list | nl** - passed
- Run **terraform output** - passed

Video link of deployment process: 
https://humberital-my.sharepoint.com/:v:/g/personal/n01760616_humber_ca/IQBBtWv-WEuPT4lbeoLExOJUARumQVhlL02vstwmCqt5vPU?nav=eyJyZWZlcnJhbEluZm8iOnsicmVmZXJyYWxBcHAiOiJPbmVEcml2ZUZvckJ1c2luZXNzIiwicmVmZXJyYWxBcHBQbGF0Zm9ybSI6IldlYiIsInJlZmVycmFsTW9kZSI6InZpZXciLCJyZWZlcnJhbFZpZXciOiJNeUZpbGVzTGlua0NvcHkifX0&e=cNpRmQ

## Conclusion
This project successfully demonstrates end-to-end Infrastructure as Code on Azure using Terraform child modules. The solution provisions networking, compute (Linux and Windows), storage, monitoring, backup, load balancing, and a managed PostgreSQL database in a modular, maintainable structure. All assignment phases were implemented, validated with terraform validate, and deployed successfully. Outputs from each child module are exposed at the root and displayed automatically after deployment.

## Reference
- https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs
- https://azure.microsoft.com/en-us/pricing/details/postgresql/flexible-server/
- https://claude.ai/new

## AI Prompt
### Entry 1
    Tool: Claude Sonnet 5
    Prompt: Show me the command  on terraform on how to provision 1 public-facing basic load balancer using azure provider. Generate the latest resources from azurerm
    Output: Quick heads-up before the code: **Azure Basic Load Balancer has been retired** — Microsoft stopped allowing new Basic LB deployments as of March 31, 2025, and fully retired the SKU on September 30, 2025. So a Basic SKU `azurerm_lb` can no longer actually be provisioned in Azure (Terraform will accept the config but the API call will fail).

I'll give you the **Standard SKU** equivalent instead, which is the direct replacement and what you'd need for a public-facing LB today. It's structurally almost identical — just `sku = "Standard"` and a Standard SKU public IP (Standard LBs require Standard public IPs).

**Latest azurerm provider: `4.79.0`** (published June 25, 2026)

```hcl
terraform {
  required_version = ">= 1.5.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.79"
    }
  }
}

provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "example" {
  name     = "rg-public-lb-example"
  location = "East US"
}

resource "azurerm_public_ip" "example" {
  name                = "pip-public-lb-example"
  location            = azurerm_resource_group.example.location
  resource_group_name = azurerm_resource_group.example.name
  allocation_method   = "Static"
  sku                 = "Standard"   # Required to pair with a Standard LB
}

resource "azurerm_lb" "example" {
  name                = "lb-public-example"
  location            = azurerm_resource_group.example.location
  resource_group_name = azurerm_resource_group.example.name
  sku                 = "Standard"   # "Basic" is no longer deployable

  frontend_ip_configuration {
    name                 = "PublicIPAddress"
    public_ip_address_id = azurerm_public_ip.example.id
  }
}

resource "azurerm_lb_backend_address_pool" "example" {
  name            = "backend-pool"
  loadbalancer_id = azurerm_lb.example.id
}

resource "azurerm_lb_probe" "example" {
  name            = "http-probe"
  loadbalancer_id = azurerm_lb.example.id
  protocol        = "Tcp"
  port            = 80
}

resource "azurerm_lb_rule" "example" {
  loadbalancer_id                = azurerm_lb.example.id
  name                            = "HTTPRule"
  protocol                        = "Tcp"
  frontend_port                   = 80
  backend_port                    = 80
  frontend_ip_configuration_name  = "PublicIPAddress"
  backend_address_pool_ids        = [azurerm_lb_backend_address_pool.example.id]
  probe_id                        = azurerm_lb_probe.example.id
}
```

A few notes:
- I added `azurerm_lb_backend_address_pool`, `azurerm_lb_probe`, and `azurerm_lb_rule` since a bare LB with just a frontend IP doesn't actually load-balance anything by itself — but if you literally just want the `azurerm_lb` resource on its own, drop everything after it.
- Standard LBs are secure-by-default (closed to inbound unless explicitly allowed via NSG), so you'll likely also want a Network Security Group on your backend subnet/NICs.
- If you're deploying VMs behind this, they'll need to be on a **Standard SKU** availability model too (can't mix Basic and Standard resources in the same LB backend).

Want me to extend this with the VMSS/VM + NSG + backend wiring, or is the LB shell enough for now?

### Entry 2
  Tool: Claude Sonnet 5
  Prompt: I needed an Azure DB for PostgreSQL Single Server instance. Provide a list of DB in Azure in table format for comparison. From cheapest to Expensive.
  Output: Quick heads up before the table: **Azure Database for PostgreSQL – Single Server was fully retired on March 28, 2025.** You can no longer create new Single Server instances — it's not available in the portal, CLI, or Terraform anymore. Anyone still using it should already be migrated to **Flexible Server**, which is the direct replacement and is actually cheaper for burstable/dev workloads since it supports stop/start (pay only for storage while stopped) and a free tier for the first 12 months.

So for your comparison, I've used **Flexible Server** as the PostgreSQL entry, sorted cheapest → most expensive tier:

| # | Database Option | Type | Cheapest Tier | Pricing Model | Typical Use Case |
|---|---|---|---|---|---|
| 1 | **Azure Table Storage** | NoSQL key-value | Pay-per-GB + transactions | Consumption-based | Simple semi-structured data, lowest cost |
| 2 | **Azure Cosmos DB (Serverless / Free Tier)** | NoSQL (multi-API) | Free tier (limited RU/storage) then RU-based | Request Units (RU) consumption | Spiky, low-traffic, globally distributed apps |
| 3 | **Azure Database for MySQL – Flexible Server (Burstable)** | Relational (open source) | Burstable B1ms tier + Stop/Start | vCore-hour + storage | Dev/test, small web apps |
| 4 | **Azure Database for PostgreSQL – Flexible Server (Burstable)** | Relational (open source) | Burstable B1ms tier + Stop/Start, free tier 12mo | vCore-hour + storage | Dev/test, small web apps, your churn dataset work |
| 5 | **Azure SQL Database – Serverless (General Purpose)** | Relational (SQL Server) | Auto-pause, billed per second | vCore-hour (compute) + storage | Intermittent/dev workloads needing SQL Server engine |
| 6 | **Azure Cache for Redis – Basic tier** | In-memory cache | Small node size | Per node-hour | Caching layer, not primary storage |
| 7 | **Azure Database for MySQL/PostgreSQL – Flexible Server (General Purpose)** | Relational | Provisioned vCores | vCore-hour + storage | Balanced production workloads |
| 8 | **Azure SQL Database – Provisioned (General Purpose)** | Relational (SQL Server) | Fixed vCores | vCore-hour + storage | Steady production workloads |
| 9 | **Azure Cosmos DB (Provisioned throughput)** | NoSQL | Fixed RU/s | RU/s pre-provisioned | High-throughput, low-latency production |
| 10 | **Azure Database for PostgreSQL/MySQL – Flexible Server (Memory Optimized)** | Relational | Provisioned, high-memory vCores | vCore-hour + storage | In-memory-speed transactional workloads |
| 11 | **Azure SQL Managed Instance** | Relational (SQL Server, near full compatibility) | Provisioned | vCore-hour + storage | Lift-and-shift from on-prem SQL Server |
| 12 | **Azure SQL Database – Business Critical / Hyperscale** | Relational (SQL Server) | High-availability tiers | vCore-hour + storage (premium) | Mission-critical, high-availability apps |
| 13 | **SQL Server on Azure VMs (IaaS)** | Relational (self-managed) | Depends on VM size + SQL license | VM cost + licensing | Full control, legacy compatibility |

**For your case specifically:** since you mentioned Single Server, migrate to **PostgreSQL Flexible Server, Burstable B1ms tier**, and use Stop/Start when you're not actively running your churn/EDA workloads — that'll keep costs closest to what you'd expect from a "cheap single-instance Postgres" setup, plus you get the free 12-month tier if this is a new resource.

Want me to sketch out the actual Terraform or Azure CLI config for a Burstable Flexible Server instance, since you've worked with Terraform before?
### Entry 3 (follow up)
  Tool: Claude Sonnet 5
  Prompt: Draft me a terraform command for the burstable flexible server instance. Make sure it's the cheapest
  Output: Good catch to lock in — here's the cheapest viable **Burstable Flexible Server** config. A few cost decisions baked in:

- **SKU: `B_Standard_B1s`** — 1 vCore / 1 GiB RAM, the smallest/cheapest burstable SKU (cheaper than the more commonly-used `B_Standard_B1ms` which has 2 GiB RAM). Fine for dev/test, EDA notebooks, low-concurrency workloads.
- **Storage: 32 GB** (32768 MB) — the minimum allowed, since storage is billed separately per GB-month.
- **No high availability** — Burstable SKUs don't support HA anyway, so nothing to disable there.
- **Backup retention: 7 days** — the minimum, since geo-redundant/longer retention costs more.
- **Geo-redundant backup: disabled** — saves the extra backup storage cost.
- **Public network access: enabled** (simpler/no VNet costs) — flag this if you need private networking; that adds a subnet/private DNS zone which I've left out here to keep it minimal. Let me know if you need it locked down and I'll add the networking block.

```hcl
terraform {
  required_version = ">= 1.5"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0"
    }
    random = {
      source  = "hashicorp/random"
      version = ">= 3.4.0"
    }
  }
}

provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "postgres_rg" {
  name     = "rg-postgres-dev"
  location = "East US"
}

resource "random_password" "postgres_admin" {
  length      = 16
  special     = true
  min_upper   = 1
  min_lower   = 1
  min_numeric = 1
  min_special = 1
}

resource "azurerm_postgresql_flexible_server" "cheapest" {
  name                = "psql-flex-dev-${random_pet.suffix.id}"
  resource_group_name = azurerm_resource_group.postgres_rg.name
  location            = azurerm_resource_group.postgres_rg.location

  version = "16"

  administrator_login    = "psqladmin"
  administrator_password = random_password.postgres_admin.result

  # Cheapest burstable SKU: 1 vCore / 1 GiB RAM
  sku_name   = "B_Standard_B1s"
  storage_mb = 32768   # 32 GB minimum

  backup_retention_days        = 7      # minimum retention
  geo_redundant_backup_enabled = false  # avoid extra backup cost

  public_network_access_enabled = true  # no VNet/private DNS = no extra cost

  zone = "1"

  tags = {
    environment = "dev"
    cost_tier   = "cheapest"
  }
}

resource "random_pet" "suffix" {
  length = 1
}

output "postgres_fqdn" {
  value = azurerm_postgresql_flexible_server.cheapest.fqdn
}

output "postgres_admin_login" {
  value = azurerm_postgresql_flexible_server.cheapest.administrator_login
}
```

**Two more moves to squeeze cost further, outside Terraform itself:**
1. **Stop the server when idle** — `az postgres flexible-server stop --name <name> --resource-group <rg>` — you're only billed for storage while stopped, not compute. You could even automate this with a scheduled Azure Automation runbook or GitHub Action if this is only used during work hours.
2. **First-time free tier** — if this is a new subscription/first Postgres Flexible Server, check the portal for free-tier eligibility (12 months limited resources) before you provision — it won't show up as a Terraform flag, it's applied automatically at first eligible deployment.

Want me to add the stop/start automation (e.g., a scheduled Azure Function or GitHub Action) so it's genuinely hands-off cheap?

