module "vpc" {
  source = "./modules/vpc"

  name            = "ecs-vpc"
  vpc_cidr        = "10.0.0.0/16"
  public_subnets  = ["10.0.1.0/24", "10.0.2.0/24"]
  private_subnets = ["10.0.3.0/24", "10.0.4.0/24"]
}
resource "aws_security_group" "ecs_sg" {
  name   = "ecs-sg"
  vpc_id = module.vpc.vpc_id

  ingress {
    from_port       = 8080
    to_port         = 8080
    protocol        = "tcp"
    security_groups = [module.alb.alb_sg_id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

module "alb" {
  source = "./modules/alb"

  name           = "ecs-alb"
  vpc_id         = module.vpc.vpc_id
  public_subnets = module.vpc.public_subnets
}

module "ecs" {
  source = "./modules/ecs"

  cluster_name = "retail-store-ecs-cluster"
  task_family  = "retail-store-ecs-ui"
  service_name = "ui"
  region       = var.region

  execution_role_arn = aws_iam_role.ecs_execution_role.arn
  task_role_arn      = aws_iam_role.ecs_task_role.arn

  private_subnets  = module.vpc.private_subnets
  ecs_sg           = aws_security_group.ecs_sg.id
  target_group_arn = module.alb.target_group_arn
}