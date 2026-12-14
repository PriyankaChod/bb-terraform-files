resource "aws_launch_template" "eks-launch-template" {
  name_prefix = "eks-launch-template-"

  instance_type = "t3.medium"
  key_name      = "shiva"

  vpc_security_group_ids = [
    aws_security_group.eks-sg.id,
    aws_eks_cluster.mycluster.vpc_config[0].cluster_security_group_id,
  ]

  lifecycle {
    create_before_destroy = true
  }
}

