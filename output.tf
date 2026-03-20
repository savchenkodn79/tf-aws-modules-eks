output "cluster_endpoint" {
  description = "Endpoint for EKS cluster plan"
  value       = aws_eks_cluster.demo01.endpoint
}

output "cluster_security_group" {
  description = "Security group IDs attached to the cluser control plane"
  value       = aws_eks_cluster.demo01.vpc_config[0].cluster_security_group_id
}

output "node_group_status" {
  description = "Status of the EKS Node Group"
  value       = aws_eks_node_group.group01.status
}

output "kubectl_config_command" {
  description = "Command to update kubeconfig for kubectl"
  value       = "aws eks update-kubeconfig --region ${var.region} --name ${aws_eks_cluster.demo01.name}"
}