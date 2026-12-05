variable "project_name" {
  description = "Name prefix for ECS resources"
  type        = string
  default     = "cloudfront-alb"
}

variable "aws_region" {
  description = "AWS region for ECS resources and log configuration"
  type        = string
}

variable "ecs_cluster_name" {
  description = "Name of the ECS cluster"
  type        = string
  default     = "cloudfront-alb-cluster"
}

variable "ecs_task_family" {
  description = "Family name of the ECS task definition"
  type        = string
  default     = "cloudfront-alb-task"
}

variable "ecs_service_name" {
  description = "Name of the ECS service"
  type        = string
  default     = "cloudfront-alb-service"
}

variable "container_name" {
  description = "Name of the container in the task definition"
  type        = string
  default     = "application"
}

variable "container_image" {
  description = "Container image URI, including tag or digest"
  type        = string
}

variable "container_port" {
  description = "Container port exposed to the ALB"
  type        = number
  default     = 80

  validation {
    condition     = var.container_port >= 1 && var.container_port <= 65535
    error_message = "container_port must be between 1 and 65535."
  }
}

variable "task_cpu" {
  description = "Fargate task CPU units"
  type        = number
  default     = 256
}

variable "task_memory" {
  description = "Fargate task memory in MiB"
  type        = number
  default     = 512
}

variable "desired_count" {
  description = "Number of ECS task instances to run"
  type        = number
  default     = 2

  validation {
    condition     = var.desired_count >= 0
    error_message = "desired_count must be zero or greater."
  }
}

variable "vpc_id" {
  description = "ID of the VPC where ECS tasks run"
  type        = string
}

variable "subnet_ids" {
  description = "Subnet IDs used by ECS tasks"
  type        = list(string)
}

variable "alb_security_group_id" {
  description = "Security group ID of the application load balancer"
  type        = string
}

variable "target_group_arn" {
  description = "ARN of the ALB target group"
  type        = string
}

variable "assign_public_ip" {
  description = "Whether ECS tasks receive public IP addresses"
  type        = bool
  default     = true
}

variable "log_retention_days" {
  description = "Number of days to retain ECS logs"
  type        = number
  default     = 30
}

variable "task_execution_role_arn" {
  description = "ARN of the IAM role assumed by ECS tasks"
  type        = string
}

variable "tags" {
  description = "Additional tags to apply to ECS resources"
  type        = map(string)
  default     = {}
}
