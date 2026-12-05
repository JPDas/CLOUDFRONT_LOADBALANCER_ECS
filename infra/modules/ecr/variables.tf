variable "repository_name" {
  description = "Name of the ECR repository"
  type        = string

  validation {
    condition     = length(trimspace(var.repository_name)) > 0
    error_message = "repository_name must not be empty."
  }
}

variable "image_tag_mutability" {
  description = "Tag mutability setting for the repository"
  type        = string
  default     = "MUTABLE"

  validation {
    condition     = contains(["MUTABLE", "IMMUTABLE"], var.image_tag_mutability)
    error_message = "image_tag_mutability must be MUTABLE or IMMUTABLE."
  }
}

variable "force_delete" {
  description = "Whether the repository is deleted even if it contains images"
  type        = bool
  default     = false
}

variable "scan_on_push" {
  description = "Whether images are scanned after being pushed"
  type        = bool
  default     = true
}

variable "encryption_type" {
  description = "Encryption type used by the repository"
  type        = string
  default     = "AES256"

  validation {
    condition     = contains(["AES256", "KMS"], var.encryption_type)
    error_message = "encryption_type must be AES256 or KMS."
  }
}

variable "lifecycle_policy" {
  description = "Optional ECR lifecycle policy JSON"
  type        = string
  default     = null
}

variable "tags" {
  description = "Additional tags to apply to the repository"
  type        = map(string)
  default     = {}
}
