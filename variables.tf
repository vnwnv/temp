variable "region" {
  description = "Alicloud region, e.g. cn-hangzhou."
  type        = string
  default     = "cn-hangzhou"
}

variable "availability_zone" {
  description = "Availability Zone ID (optional). If empty, selects the first zone that supports VSwitch creation."
  type        = string
  default     = null
}

variable "vpc_name" {
  description = "VPC name."
  type        = string
  default     = "demo-vpc"
}

variable "vpc_cidr" {
  description = "VPC CIDR block."
  type        = string
  default     = "10.10.0.0/16"
}

variable "vswitch_name" {
  description = "VSwitch name."
  type        = string
  default     = "demo-vswitch"
}

variable "vswitch_cidr" {
  description = "VSwitch CIDR block (must be inside vpc_cidr)."
  type        = string
  default     = "10.10.1.0/24"
}

variable "security_group_name" {
  description = "Security group name."
  type        = string
  default     = "demo-ecs-sg"
}

variable "ssh_ingress_cidr" {
  description = "Source CIDR allowed to access SSH."
  type        = string
  default     = "0.0.0.0/0"
}

variable "instance_name" {
  description = "ECS instance name."
  type        = string
  default     = "demo-ecs"
}

variable "instance_type" {
  description = "ECS instance type (optional). If empty, selects the first available 2C4G type in the selected zone."
  type        = string
  default     = null
}

variable "image_id" {
  description = "Image ID (optional). If empty, selects the most recent official Ubuntu 22 image."
  type        = string
  default     = null
}

variable "instance_password" {
  description = "ECS login password (recommended to pass via tfvars or TF_VAR_instance_password)."
  type        = string
  sensitive   = true
}

variable "internet_max_bandwidth_out" {
  description = "Public outbound bandwidth (Mbps)."
  type        = number
  default     = 5

  validation {
    condition     = var.internet_max_bandwidth_out >= 0 && var.internet_max_bandwidth_out <= 100
    error_message = "internet_max_bandwidth_out must be between 0 and 100."
  }
}

variable "system_disk_category" {
  description = "System disk category."
  type        = string
  default     = "cloud_essd"
}

variable "system_disk_size" {
  description = "System disk size in GiB."
  type        = number
  default     = 40

  validation {
    condition     = var.system_disk_size >= 20
    error_message = "system_disk_size must be at least 20 GiB."
  }
}

variable "tags" {
  description = "Common tags."
  type        = map(string)
  default     = {}
}
