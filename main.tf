# Root Configuration - Module Invocations

# Create Azure DevOps Projects using the project module
module "projects" {
  source = "./modules/project"

  for_each = var.projects

  name        = each.key
  description = each.value.description
  visibility  = "private"
}

# Create Azure DevOps Git Repositories using the repository module
module "repositories" {
  source = "./modules/repository"

  for_each = var.repositories

  name       = each.key
  project_id = module.projects[each.value.project_name].id
}
