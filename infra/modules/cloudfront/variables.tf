variable "project_name" {
  description = "Project name for resource naming"
  type        = string
  default     = "cloudfront-alb"
}

variable "alb_dns_name" {
  description = "DNS name of the ALB origin"
  type        = string
}

variable "acm_certificate_arn" {
  description = "Optional ACM certificate ARN in us-east-1 for a custom domain"
  type        = string
  default     = null
}

variable "tags" {
  description = "Additional tags to apply to CloudFront resources"
  type        = map(string)
  default     = {}
}

