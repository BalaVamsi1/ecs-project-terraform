variable "region" {
  default = "ap-south-1"
}

variable "execution_role_arn" {
  description = "ECS Task Execution Role ARN"
}

variable "task_role_arn" {
  description = "ECS Task Role ARN"
}