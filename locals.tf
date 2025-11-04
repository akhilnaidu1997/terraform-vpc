locals {
  common_name = "${var.project}-${var.environment}"
  common_tags = {
    Project = var.project
    Environment = var.environment
    Terraform = "True"
  }
  availability_zones = slice(data.aws_availability_zones.available.names, 0, 2)
  route_table = data.aws_vpc.default.main_route_table_id
}