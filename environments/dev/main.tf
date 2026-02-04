variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Project name"
  type        = string
  default     = "poc-openapi"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "dev"
}

module "api_gateway" {
  source = "../../infrastructure"
  
  project_name = var.project_name
  environment  = var.environment
  aws_region   = var.aws_region
}

output "api_url" {
  description = "API Gateway URL"
  value       = module.api_gateway.api_gateway_url
}
