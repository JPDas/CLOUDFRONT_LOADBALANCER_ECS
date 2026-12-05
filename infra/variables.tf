variable "aws_region" {
  description = "AWS region for resources"
  type        = string
  default     = "ap-southeast-2"
}

variable "project_name" {
  description = "Project name used for resource naming"
  type        = string
  default     = "cloudfront-alb"
}

variable "environment" {
  description = "Deployment environment name"
  type        = string
  default     = "test"
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidr1" {
  description = "CIDR block for public subnet 1"
  type        = string
  default     = "10.0.1.0/24"
}

variable "public_subnet_cidr2" {
  description = "CIDR block for public subnet 2"
  type        = string
  default     = "10.0.2.0/24"
}

variable "public_subnet_cidr3" {
  description = "CIDR block for public subnet 3"
  type        = string
  default     = "10.0.3.0/24"
}

variable "private_subnet_cidr" {
  description = "CIDR block for the private subnet"
  type        = string
  default     = "10.0.10.0/24"
}

variable "ecr_repository_name" {
  description = "Name of the ECR repository"
  type        = string
  default     = "cloudfront-alb-app"
}

variable "container_name" {
  description = "Name of the ECS container"
  type        = string
  default     = "application"
}

variable "container_image_tag" {
  description = "Initial image tag used by ECS"
  type        = string
  default     = "latest"
}

variable "container_port" {
  description = "Port exposed by the container and ALB target"
  type        = number
  default     = 80
}

variable "health_check_path" {
  description = "ALB target health check path"
  type        = string
  default     = "/"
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
  description = "Number of ECS tasks"
  type        = number
  default     = 2
}

variable "log_retention_days" {
  description = "CloudWatch log retention period in days"
  type        = number
  default     = 30
}

variable "acm_certificate_arn" {
  description = "Optional ACM certificate ARN in us-east-1"
  type        = string
  default     = null
}
