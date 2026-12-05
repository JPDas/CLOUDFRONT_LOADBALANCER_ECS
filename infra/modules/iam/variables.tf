variable "project_name" {
  description = "Name prefix for IAM resources"
  type        = string
  default     = "cloudfront-alb"
}

variable "ecr_repository_arn" {
  description = "ARN of the ECR repository ECS can pull from"
  type        = string
}

variable "container_name" {
  description = "Container name used in the ECS CloudWatch log group"
  type        = string
  default     = "application"
}

variable "tags" {
  description = "Additional tags to apply to IAM resources"
  type        = map(string)
  default     = {}
}
