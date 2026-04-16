# EC2 Instance
resource "aws_instance" "monitoring_instance" {
  ami           = var.ami_id
  instance_type = var.instance_type

  tags = {
    Name = "sudheer-instance"
  }
}

# SNS Topic
resource "aws_sns_topic" "alerts" {
  name = "cpu-alerts-topic"
}

# SNS Email Subscription (VERY IMPORTANT)
resource "aws_sns_topic_subscription" "email_sub" {
  topic_arn = aws_sns_topic.alerts.arn
  protocol  = "email"
  endpoint  = var.email
}

# CloudWatch Alarm
resource "aws_cloudwatch_metric_alarm" "cpu_alarm" {
  alarm_name          = "High-CPU-Alarm"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 2
  metric_name         = "CPUUtilization"
  namespace           = "AWS/EC2"
  period              = 120
  statistic           = "Average"
  threshold           = 70

  alarm_description = "Triggers when CPU exceeds 70%"

  dimensions = {
    InstanceId = aws_instance.monitoring_instance.id
  }