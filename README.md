# ☁️ Azure Landing Zone — Terraform (15-12-2026)

🚀 An **Azure Landing Zone** is a preconfigured, secure, scalable, and governed architecture platform that provides a standardized foundation for deploying and running application workloads on Microsoft Azure.

This repository provisions Azure infrastructure using modular **Terraform** code targeting the `dev` environment.

---

## ✨ Features

- 🧩 **Reusable Terraform Modules** — Separate modules for Azure Resource Groups and Storage Accounts.
- 🔁 **Dynamic Resource Creation** — Uses `for_each` loops so multiple resources can be added easily via variables.
- 🔗 **Explicit Dependencies** — Ensures Resource Groups are created before dependent Storage Accounts (`depends_on`).
- 🌍 **Environment-Based Structure** — Keeps environment configuration isolated inside `enviornment/dev`.
- 🔒 **Clean Git Hygiene** — Includes a Terraform `.gitignore` to exclude state files, `.terraform/`, crash logs, and override files.

---

## 📂 Repository Structure

```text
.
├── enviornment/
│   └── dev/
│       ├── main.tf            # Calls the resource group and storage account modules
│       ├── provider.tf        # Configures the hashicorp/azurerm provider
│       ├── variable.tf        # Declares environment input variables
│       └── terraform.tfvars   # Variable values for the dev environment
├── module/
│   ├── azurerm_resource_group/
│   │   ├── main.tf            # Creates azurerm_resource_group resources with for_each
│   │   └── variable.tf        # Declares the rgs variable
│   └── azurerm_storage_account/
│       ├── main.tf            # Creates azurerm_storage_account resources with for_each
│       └── variable.tf        # Declares the storage_account variable
├── .gitignore                 # Ignores Terraform local state, cache, and logs
└── README.md
```

---

## 🏗️ Provisioned Resources (`dev`)

| Resource Type | Module | Key | Name | Location | Details |
| :--- | :--- | :--- | :--- | :--- | :--- |
| 🗂️ Resource Group | `azurerm_resource_group` | `rg1` | `rg-sandeep` | `eastus` | Primary resource group |
| 💾 Storage Account | `azurerm_storage_account` | `stg` | `lovemyboy123` | `eastus` | Tier: `Standard`, Replication: `LRS`, RG: `rg-sandeep` |

> **📝 Note:** Azure Storage Account names must be globally unique across Azure (3–24 lowercase letters and numbers). Update `name` in `enviornment/dev/terraform.tfvars` if needed before applying.

---

## 🛠️ Prerequisites

- 🧱 [Terraform](https://developer.hashicorp.com/terraform/downloads) installed
- ☁️ [Azure CLI](https://learn.microsoft.com/en-us/cli/azure/install-azure-cli) installed and authenticated (`az login`)
- 💳 An active Azure subscription with permissions to create Resource Groups and Storage Accounts

### 🔌 Provider Configuration

Defined in [`enviornment/dev/provider.tf`](./enviornment/dev/provider.tf):

- **Provider:** `hashicorp/azurerm`
- **Version:** `5.16.0`

---

## ⚙️ Usage

1. **🔐 Authenticate with Azure:**
   ```bash
   az login
   ```

2. **📁 Navigate to the `dev` environment directory:**
   ```bash
   cd enviornment/dev
   ```

3. **📥 Initialize Terraform (downloads provider & registers modules):**
   ```bash
   terraform init
   ```

4. **✅ Validate the configuration:**
   ```bash
   terraform validate
   ```

5. **📋 Preview the execution plan:**
   ```bash
   terraform plan
   ```

6. **🚀 Apply the configuration:**
   ```bash
   terraform apply
   ```

7. **🧹 Destroy resources when no longer needed:**
   ```bash
   terraform destroy
   ```

---

## 🔧 Configuration Variables

Defined in `enviornment/dev/variable.tf` and populated in `enviornment/dev/terraform.tfvars`:

### `rgs` (Resource Groups)
```hcl
rgs = {
  rg1 = {
    name     = "rg-sandeep"
    location = "eastus"
  }
}
```

### `storage_account` (Storage Accounts)
```hcl
storage_account = {
  stg = {
    name                     = "lovemyboy123"
    resource_group_name      = "rg-sandeep"
    location                 = "eastus"
    account_tier             = "Standard"
    account_replication_type = "LRS"
  }
}
```

---

## ➕ Adding More Resources

Because both modules use `for_each`, you can add additional Resource Groups or Storage Accounts simply by adding new map entries to `enviornment/dev/terraform.tfvars`—no changes to the module code required!

---

## ⚠️ Important Notes

- 🙈 Never commit Terraform state files (`*.tfstate`, `*.tfstate.*`) or secrets to version control (already covered by `.gitignore`).
- 📝 The environment directory is currently named `enviornment/` — make sure to use that exact path when running Terraform commands.
- 🔎 In `enviornment/dev/provider.tf`, `azurerm` is pinned to `5.16.0`. Ensure your environment and Terraform setup support that provider version (or update it if needed).
