# Azure DevOps Git Repositories

resource "azuredevops_git_repository" "repositories" {
  for_each = var.repositories

  project_id = azuredevops_project.projects[each.value.project_name].id
  name       = each.key

  initialization {
    init_type = "Clean"
  }
}
