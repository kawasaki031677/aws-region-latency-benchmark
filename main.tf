module "tokyo" {
  source       = "./modules/alb_fixed_response"
  providers    = { aws = aws.tokyo }
  region_name  = "ap-northeast-1"
  project_name = var.project_name
}

module "osaka" {
  source       = "./modules/alb_fixed_response"
  providers    = { aws = aws.osaka }
  region_name  = "ap-northeast-3"
  project_name = var.project_name
}

module "singapore" {
  source       = "./modules/alb_fixed_response"
  providers    = { aws = aws.singapore }
  region_name  = "ap-southeast-1"
  project_name = var.project_name
}

module "virginia" {
  source       = "./modules/alb_fixed_response"
  providers    = { aws = aws.virginia }
  region_name  = "us-east-1"
  project_name = var.project_name
}

module "saopaulo" {
  source       = "./modules/alb_fixed_response"
  providers    = { aws = aws.sao_paulo }
  region_name  = "sa-east-1"
  project_name = var.project_name
}