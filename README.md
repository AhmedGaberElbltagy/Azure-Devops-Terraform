# Azure DevOps Terraform Configuration

Terraform configuration to create and manage Azure DevOps projects and Git repositories. Designed for **air-gapped (offline) environments**.

## Prerequisites

- Terraform >= 1.0.0
- Azure DevOps organization or Azure DevOps Server instance
- Personal Access Token (PAT) with appropriate permissions

### Required PAT Scopes

| Scope | Permission | Purpose |
|-------|------------|---------|
| Project and Team | Read, write, & manage | Create/manage projects |
| Code | Read & write | Create/manage repositories |

---

## Air-Gapped Environment Setup

### Step 1: Download Terraform Binary

On a machine with internet access:

```powershell
# Download Terraform for Windows
Invoke-WebRequest -Uri "https://releases.hashicorp.com/terraform/1.7.0/terraform_1.7.0_windows_amd64.zip" -OutFile terraform.zip
Expand-Archive terraform.zip -DestinationPath terraform
```

### Step 2: Download the Azure DevOps Provider

```powershell
# Create provider mirror structure
$providerPath = "terraform-providers\registry.terraform.io\microsoft\azuredevops\1.0.1\windows_amd64"
New-Item -ItemType Directory -Path $providerPath -Force

# Download provider
$providerUrl = "https://releases.hashicorp.com/terraform-provider-azuredevops/1.0.1/terraform-provider-azuredevops_1.0.1_windows_amd64.zip"
Invoke-WebRequest -Uri $providerUrl -OutFile provider.zip
Expand-Archive provider.zip -DestinationPath $providerPath
```

### Step 3: Transfer to Air-Gapped Environment

Copy the following to your air-gapped machine:
- `terraform.exe` binary
- `terraform-providers` directory (the provider mirror)
- This Terraform configuration

### Step 4: Configure Terraform CLI

Copy `.terraformrc.example` to your Terraform config location:

```powershell
# Windows
Copy-Item .terraformrc.example $env:APPDATA\terraform.rc

# Update the path in terraform.rc to match your provider mirror location
```

---

## Quick Start

### 1. Configure Variables

```powershell
# Copy the example file
Copy-Item terraform.tfvars.example terraform.tfvars

# Edit terraform.tfvars with your values
```

### 2. Set Your PAT Securely

Instead of storing the PAT in the tfvars file, use an environment variable:

```powershell
$env:TF_VAR_personal_access_token = "your-pat-here"
```

### 3. Initialize and Apply

```powershell
# Initialize Terraform (uses local provider mirror in air-gapped)
terraform init

# Preview changes
terraform plan

# Apply changes
terraform apply
```

---

## Configuration Examples

### Minimal Project

```hcl
projects = {
  "my-project" = {}
}
```

### Project with Custom Settings

```hcl
projects = {
  "my-project" = {
    description        = "Team project description"
    visibility         = "private"
    version_control    = "Git"
    work_item_template = "Scrum"
    features = {
      boards       = "enabled"
      repositories = "enabled"
      pipelines    = "enabled"
      testplans    = "disabled"
      artifacts    = "enabled"
    }
  }
}
```

### Additional Repositories

```hcl
repositories = {
  "frontend" = {
    project_name = "my-project"
    init_type    = "Clean"
  }
  "backend" = {
    project_name = "my-project"
    init_type    = "Clean"
  }
}
```

---

## File Structure

```
├── provider.tf              # Terraform & provider configuration
├── variables.tf             # Input variable definitions
├── main.tf                  # Module invocations
├── outputs.tf               # Output definitions
├── modules/
│   ├── project/             # Project module
│   │   ├── main.tf          # Project resource
│   │   ├── variables.tf     # Project inputs
│   │   └── outputs.tf       # Project outputs
│   └── repository/          # Repository module
│       ├── main.tf          # Repository resource
│       ├── variables.tf     # Repository inputs
│       └── outputs.tf       # Repository outputs
├── terraform.tfvars.example # Example variable values
├── .terraformrc.example     # Air-gapped CLI config
└── README.md                # This file
```

---

## Outputs

After applying, Terraform will output:

- `project_ids` - Map of project names to IDs
- `project_urls` - Map of project names to web URLs
- `repository_ids` - Map of repository names to IDs
- `repository_urls` - Map of repository names to clone URLs
- `repository_web_urls` - Map of repository names to web URLs

---

## Troubleshooting

### Provider Not Found

Ensure your provider mirror path in `terraform.rc` matches where you placed the provider files.

### Authentication Failed

- Verify your PAT has not expired
- Ensure PAT has the required scopes
- Check the org_service_url is correct

### Air-Gapped Init Fails

Ensure the provider mirror structure is correct:
```
terraform-providers/
└── registry.terraform.io/
    └── microsoft/
        └── azuredevops/
            └── 1.0.1/
                └── windows_amd64/
                    └── terraform-provider-azuredevops_v1.0.1.exe
```
