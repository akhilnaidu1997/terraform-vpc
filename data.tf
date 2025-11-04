data "aws_availability_zones" "available" {
  state = "available"
#   filter {
#     name   = "Name"
#     values = ["roboshop-dev"]
#   }
}
data "aws_vpc" "default" {
  default = true
}
data "aws_route_table" "selected" {
  vpc_id = data.aws_vpc.default.id
}