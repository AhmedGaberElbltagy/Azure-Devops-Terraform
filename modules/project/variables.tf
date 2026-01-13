# Project Module - Input Variables

variable "name" {
  description = "Name of the Azure DevOps project"
  type        = string
}

variable "description" {
  description = "Description of the project"
  type        = string
  default     = ""
}

variable "visibility" {
  description = "Visibility of the project (private or public)"
  type        = string
  default     = "private"

  validation {
    condition     = contains(["private", "public"], var.visibility)
    error_message = "Visibility must be either 'private' or 'public'."
  }
}
