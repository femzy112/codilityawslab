# Monitoring Module - CloudWatch alarms and monitoring

# SQS Queue Depth Alarm
resource "aws_cloudwatch_metric_alarm" "sqs_messages" {
  alarm_name          = "sqs-messages-${var.environment}"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 2
  metric_name         = "ApproximateNumberOfMessagesVisible"
  namespace           = "AWS/SQS"
  period              = 300
  statistic           = "Average"
  threshold           = 10
  alarm_description   = "This metric monitors SQS queue depth"

  dimensions = {
    QueueName = var.sqs_queue_name
  }

  tags = merge(var.common_tags, {
    Environment = var.environment
    Purpose     = "monitoring"
  })
}
