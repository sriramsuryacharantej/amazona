# --- Data source to fetch EC2 worker instance IDs launched by EKS ---
data "aws_instances" "eks_workers" {
  filter {
    name   = "tag:eks:cluster-name"
    values = [aws_eks_cluster.amazona.name]
  }

  depends_on = [aws_eks_node_group.amazona_nodes]
}

# --- Outputs ---
output "vpc_id" {
  description = "Created VPC ID"
  value       = aws_vpc.amazona.id
}

output "public_subnet_ids" {
  description = "Created Public Subnet IDs"
  value       = aws_subnet.public[*].id
}

output "internet_gateway_id" {
  description = "Created Internet Gateway ID"
  value       = aws_internet_gateway.amazona.id
}

output "route_table_id" {
  description = "Created Public Route Table ID"
  value       = aws_route_table.public.id
}

output "eks_cluster_name" {
  description = "EKS Cluster Name"
  value       = aws_eks_cluster.amazona.name
}

output "eks_cluster_endpoint" {
  description = "EKS Cluster API Server Endpoint"
  value       = aws_eks_cluster.amazona.endpoint
}

output "eks_cluster_security_group_id" {
  description = "Security Group ID created by EKS"
  value       = aws_eks_cluster.amazona.vpc_config[0].cluster_security_group_id
}

output "eks_node_group_name" {
  description = "EKS Managed Node Group Name"
  value       = aws_eks_node_group.amazona_nodes.node_group_name
}

output "ec2_worker_instance_ids" {
  description = "EC2 Instance IDs of the EKS Worker Nodes"
  value       = data.aws_instances.eks_workers.ids
}

output "kubeconfig_command" {
  description = "Command to connect kubectl to this cluster"
  value       = "aws eks update-kubeconfig --region ${var.aws_region} --name ${aws_eks_cluster.amazona.name}"
}