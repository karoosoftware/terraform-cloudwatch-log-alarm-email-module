output "alarm_name" {
  description = "Name of the CloudWatch metric alarm."
  value       = aws_cloudwatch_metric_alarm.this.alarm_name
}

output "alarm_arn" {
  description = "ARN of the CloudWatch metric alarm."
  value       = aws_cloudwatch_metric_alarm.this.arn
}

output "metric_filter_name" {
  description = "Name of the CloudWatch Logs metric filter."
  value       = aws_cloudwatch_log_metric_filter.this.name
}

output "sns_topic_name" {
  description = "Name of the SNS topic used for alarm notifications."
  value       = aws_sns_topic.this.name
}

output "sns_topic_arn" {
  description = "ARN of the SNS topic used for alarm notifications."
  value       = aws_sns_topic.this.arn
}
