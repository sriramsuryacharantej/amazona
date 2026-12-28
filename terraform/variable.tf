variable "aws_region" {
  description = "AWS region for Amazona infrastructure"
  type        = string
  default     = "ap-south-1"
}

variable "cluster_name" {
  description = "Amazon EKS cluster name"
  type        = string
  default     = "amazona-eks"
}

variable "vpc_cidr" {
  description = "VPC CIDR block"
  type        = string
  default     = "10.0.0.0/16"
}

variable "node_instance_type" {
  description = "EC2 instance type for EKS worker nodes"
  type        = string
  default     = "t3.small"
}