provider "aws" {
  region = var.aws_region
}

locals {
  common_tags = {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

module "vpc" {
  source = "./modules/vpc"

  project_name        = var.project_name
  vpc_cidr            = var.vpc_cidr
  public_subnet_cidr1 = var.public_subnet_cidr1
  public_subnet_cidr2 = var.public_subnet_cidr2
  public_subnet_cidr3 = var.public_subnet_cidr3
  private_subnet_cidr = var.private_subnet_cidr
  tags                = local.common_tags
}

module "alb" {
  source = "./modules/alb"

  project_name      = var.project_name
  vpc_id            = module.vpc.vpc_id
  public_subnet_ids = module.vpc.public_subnet_ids
  target_port       = var.container_port
  target_type       = "ip"
  health_check_path = var.health_check_path
  tags              = local.common_tags
}

module "ecr" {
  source = "./modules/ecr"

  repository_name      = var.ecr_repository_name
  image_tag_mutability = "MUTABLE"
  force_delete         = true
  scan_on_push         = true
  encryption_type      = "AES256"
  tags                 = local.common_tags
}

module "iam" {
  source = "./modules/iam"

  project_name       = var.project_name
  container_name     = var.container_name
  ecr_repository_arn = module.ecr.repository_arn
  tags               = local.common_tags
}

module "ecs" {
  source = "./modules/ecs"

  project_name            = var.project_name
  aws_region              = var.aws_region
  ecs_cluster_name        = "${var.project_name}-cluster"
  ecs_task_family         = "${var.project_name}-task"
  ecs_service_name        = "${var.project_name}-service"
  container_name          = var.container_name
  container_image         = "${module.ecr.repository_url}:${var.container_image_tag}"
  container_port          = var.container_port
  task_cpu                = var.task_cpu
  task_memory             = var.task_memory
  desired_count           = var.desired_count
  vpc_id                  = module.vpc.vpc_id
  subnet_ids              = module.vpc.public_subnet_ids
  alb_security_group_id   = module.alb.alb_security_group_id
  target_group_arn        = module.alb.target_group_arn
  task_execution_role_arn = module.iam.ecs_task_execution_role_arn
  assign_public_ip        = true
  log_retention_days      = var.log_retention_days
  tags                    = local.common_tags
}

module "cloudfront" {
  source = "./modules/cloudfront"

  project_name        = var.project_name
  alb_dns_name        = module.alb.alb_dns_name
  acm_certificate_arn = var.acm_certificate_arn
  tags                = local.common_tags
}
