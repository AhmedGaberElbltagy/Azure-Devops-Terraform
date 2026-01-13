# Repository Module - Outputs

output "id" {
  description = "The ID of the created repository"
  value       = azuredevops_git_repository.this.id
}

output "name" {
  description = "The name of the created repository"
  value       = azuredevops_git_repository.this.name
}

output "remote_url" {
  description = "Git clone URL for the repository"
  value       = azuredevops_git_repository.this.remote_url
}

output "web_url" {
  description = "Web URL for the repository"
  value       = azuredevops_git_repository.this.web_url
}
