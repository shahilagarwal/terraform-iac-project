resource "aws_cloudwatch_metric_alarm" "cpu_alarm" {
  alarm_name = "${var.environment}-high-cpu"

  comparison_operator = "GreaterThanThreshold"

  evaluation_periods = 2

  metric_name = "CPUUtilization"

  namespace = "AWS/EC2"

  period = 120

  statistic = "Average"

  threshold = 70

  alarm_description = "This alarm monitors EC2 CPU"

  dimensions = {
    InstanceId = var.instance_id
  }
}