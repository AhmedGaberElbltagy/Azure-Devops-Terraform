# Outputs

output "project_ids" {
  description = "Map of project names to their IDs"
  value = {
    for name, project in module.projects : name => project.id
  }
}

output "project_urls" {
  description = "Map of project names to their web URLs"
  value = {
    for name, project in module.projects : name => "${var.org_service_url}/${name}"
  }
}

output "repository_ids" {
  description = "Map of repository names to their IDs"
  value = {
    for name, repo in module.repositories : name => repo.id
  }
}

output "repository_urls" {
  description = "Map of repository names to their clone URLs"
  value = {
    for name, repo in module.repositories : name => repo.remote_url
  }
}

output "repository_web_urls" {
  description = "Map of repository names to their web URLs"
  value = {
    for name, repo in module.repositories : name => repo.web_url
  }
}
