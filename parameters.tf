resource "aws_ssm_parameter" "vpc_id" {
  name  = "${var.project}-${var.environment}-vpc-id"
  type  = "String"
  value = aws_vpc.main.id
}