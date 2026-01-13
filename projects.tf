# Azure DevOps Projects

resource "azuredevops_project" "projects" {
  for_each = var.projects

  name        = each.key
  description = each.value.description
  visibility  = "private"
}
