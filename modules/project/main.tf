# Project Module - Main Resource

resource "azuredevops_project" "this" {
  name        = var.name
  description = var.description
  visibility  = var.visibility
}
