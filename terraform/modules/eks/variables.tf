variable "cluster_name" {
  type        = string
  description = "Name of the EKS cluster"
}

variable "environment" {
  type        = string
  description = "Environment name (e.g. dev)"
}

variable "vpc_id" {
  type        = string
  description = "VPC ID where cluster should be deployed"
}

variable "private_subnet_ids" {
  type        = list(string)
  description = "List of private subnet IDs for EKS worker nodes"
}

variable "node_instance_types" {
  type        = list(string)
  description = "Instance types for node group"
  default     = ["t3.medium"]
}

variable "desired_size" {
  type        = number
  description = "Desired number of worker nodes"
  default     = 2
}

variable "max_size" {
  type        = number
  description = "Maximum number of worker nodes"
  default     = 4
}

variable "min_size" {
  type        = number
  description = "Minimum number of worker nodes"
  default     = 1
}
