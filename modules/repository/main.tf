# Repository Module - Main Resource

resource "azuredevops_git_repository" "this" {
  project_id = var.project_id
  name       = var.name

  initialization {
    init_type = var.init_type
  }
}
