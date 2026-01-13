# Input Variables

variable "org_service_url" {
  description = "The URL of the Azure DevOps organization or server"
  type        = string
  # For Azure DevOps Services: https://dev.azure.com/your-org
  # For Azure DevOps Server:   https://your-server/tfs or https://your-server/DefaultCollection
}

variable "personal_access_token" {
  description = "Personal Access Token for Azure DevOps authentication"
  type        = string
  sensitive   = true
}

variable "projects" {
  description = "Map of projects to create"
  type = map(object({
    description = optional(string, "")
  }))
  default = {}
}

variable "repositories" {
  description = "Map of Git repositories to create"
  type = map(object({
    project_name = string
  }))
  default = {}
}
