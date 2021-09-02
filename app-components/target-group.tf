resource "aws_lb_target_group" "target-group" {
  name                = "${var.COMPONENT}-${var.ENV}-tg"
  port                = 80
  protocol            = "HTTP"
  vpc_id              = data.terraform_remote_state.vpc.outputs.VPC_ID
}

resource "aws_lb_target_group_attachment" "targets" {
  count               = local.TARGETS_COUNT
  target_group_arn    = aws_lb_target_group.target-group.arn
  target_id           = element(local.TARGETS, count.index )
  port                = 8080
}

locals {
  TARGETS_COUNT       = var.OD_INSTANCE_COUNT + var.SPOT_INSTANCE_COUNT
  TARGETS             = concat(aws_instance.od-instance.*.id, aws_spot_instance_request.instances.*.spot_instance_id)
}

resource "aws_lb_listener_rule" "rule" {
  listener_arn        = aws_lb_listener.front_end.arn
  priority            = 99

  action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.static.arn
  }

  condition {
    host_header {
      values        = ["my-service.*.terraform.io"]
    }
  }
}
