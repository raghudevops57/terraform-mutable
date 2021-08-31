resource "aws_spot_instance_request" "instances" {
  count                 = var.SPOT_INSTANCE_COUNT
  ami                   = data.aws_ami.ami.id
  instance_type         = var.INSTANCE_TYPE
  wait_for_fulfillment  = true
}


