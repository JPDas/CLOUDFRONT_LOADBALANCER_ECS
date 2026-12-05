variable "project_name" {
  description = "Name prefix for ALB resources"
  type        = string
  default     = "cloudfront-alb"
}

variable "vpc_id" {
  description = "ID of the VPC where the ALB is created"
  type        = string
}

variable "public_subnet_ids" {
  description = "Public subnet IDs used by the internet-facing ALB"
  type        = list(string)

  validation {
    condition     = length(var.public_subnet_ids) >= 2
    error_message = "An ALB requires at least two public subnet IDs in different availability zones."
  }
}

variable "target_port" {
  description = "Port where application targets receive traffic"
  type        = number
  default     = 80

  validation {
    condition     = var.target_port >= 1 && var.target_port <= 65535
    error_message = "target_port must be between 1 and 65535."
  }
}

variable "target_type" {
  description = "Type of target for the target group"
  type        = string
  default     = "ip"

  validation {
    condition     = contains(["instance", "ip", "lambda", "alb"], var.target_type)
    error_message = "target_type must be instance, ip, lambda, or alb."
  }
}

variable "health_check_path" {
  description = "HTTP path used for ALB health checks"
  type        = string
  default     = "/"
}

variable "deregistration_delay" {
  description = "Seconds to wait before deregistering targets"
  type        = number
  default     = 300
}

variable "tags" {
  description = "Additional tags to apply to ALB resources"
  type        = map(string)
  default     = {}
}
