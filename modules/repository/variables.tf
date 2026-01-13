# Repository Module - Input Variables

variable "name" {
  description = "Name of the Git repository"
  type        = string
}

variable "project_id" {
  description = "ID of the Azure DevOps project where the repository will be created"
  type        = string
}

variable "init_type" {
  description = "Initialization type for the repository"
  type        = string
  default     = "Clean"

  validation {
    condition     = contains(["Clean", "Import", "Uninitialized"], var.init_type)
    error_message = "Init type must be one of: Clean, Import, Uninitialized."
  }
}
