
# User-provided resource-specific tags (optional)
variable "vpc_tags" {
  type = map
  default = {}
   
}

variable "igw_tags" {
  type = map
  default = {}
   
}
variable "private_subnet_tags" {
  type = map
  default = {}
   
}
variable "backend_subnet_tags" {
  type = map
  default = {}
   
}
variable "database_subnet_tags" {
  type = map
  default = {}
   
}

variable "_route_table_tags" {
  type = map
  default = {}
   
}

variable "frontend_route_table_tags" {
  type = map
  default = {}
   
}

variable "backend_route_table_tags" {
  type = map
  default = {}
   
}

variable "database_route_table_tags" {
  type = map
  default = {}
   
}

# User-provide mandatory
variable "project" {
  type = string
}

# User-provide mandatory 
variable "environment" {
  type = string
}

# User-provide mandatory 
variable "cidr_block" {
  type = string

}

variable "public_subnet_cidr" {
    type = list
    default = ["10.0.1.0/24","10.0.2.0/24"]
  
}

variable "backend_subnet_cidr" {
   type = list
    default = ["10.0.3.0/24","10.0.4.0/24"]
}
variable "database_subnet_cidr" {
   type = list
    default = ["10.0.5.0/24","10.0.6.0/24"]
}

variable "is_peering_required" {
  type = bool
  default = false
}