resource "aws_subnet" "this" {
  vpc_id            = var.vpc_id
  cidr_block        = var.subnet_cidr
  availability_zone = var.availability_zone

  tags = merge(
    {
      Name       = "${var.subnet_type}-subnet-${var.availability_zone}",
      SubnetType  = var.subnet_type
    },
    var.tags
  )
}