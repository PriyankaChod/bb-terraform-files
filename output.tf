output "configured" {
  value = "aws eks update-kubeconfig --name ${aws_eks_cluster.mycluster.name} --region us-east-1"
}
