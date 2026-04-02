variable "cluster_name" {}
variable "task_family" {}
variable "service_name" {}
variable "region" {}

variable "execution_role_arn" {}
variable "task_role_arn" {}

variable "private_subnets" {}
variable "ecs_sg" {}
variable "target_group_arn" {}