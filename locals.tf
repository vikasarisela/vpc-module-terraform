locals {
  
  common_name_suffix = "${var.project}-${var.environment}"

  # 1. Common tags applied to EVERY resource in this stack
  common_tags = {
    Project     = "3-tier-web-app"
    Environment = "dev"
    ManagedBy   = "Terraform"
    Owner       = "platform-team"
  }

    azs = slice(data.aws_availability_zones.available.names,0,2)
}