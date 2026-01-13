# Project Module - Outputs

output "id" {
  description = "The ID of the created project"
  value       = azuredevops_project.this.id
}

output "name" {
  description = "The name of the created project"
  value       = azuredevops_project.this.name
}

output "process_template_id" {
  description = "The process template ID of the project"
  value       = azuredevops_project.this.process_template_id
}
