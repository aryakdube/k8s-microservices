variable "aws_region" {
  type        = string
  description = "AWS region to deploy resources"
  default     = "ap-south-1"
}

variable "environment" {
  type        = string
  description = "Environment name"
  default     = "dev"
}

variable "cluster_name" {
  type        = string
  description = "Name of the EKS cluster"
  default     = "microservices-dev-cluster"
}

variable "vpc_cidr" {
  type        = string
  description = "CIDR block for the VPC"
  default     = "10.0.0.0/16"
}

variable "enable_monitoring" {
  type        = bool
  description = "Enable deployment of Prometheus and Grafana monitoring stack"
  default     = true
}

variable "grafana_admin_password" {
  type        = string
  description = "Admin password for Grafana dashboard"
  default     = "admin"
  sensitive   = true
}

