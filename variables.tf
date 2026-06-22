variable "metric_filter_name" {
  description = "Name of the CloudWatch Logs metric filter."
  type        = string
}

variable "log_group_name" {
  description = "Name of the CloudWatch Logs log group to scan."
  type        = string
}

variable "filter_pattern" {
  description = "CloudWatch Logs filter pattern that emits the metric."
  type        = string
}

variable "metric_name" {
  description = "Name of the custom CloudWatch metric emitted by the log metric filter."
  type        = string
}

variable "metric_namespace" {
  description = "Namespace of the custom CloudWatch metric emitted by the log metric filter."
  type        = string
}

variable "metric_value" {
  description = "Metric value emitted for each matching log event."
  type        = number
  default     = 1
}

variable "alarm_name" {
  description = "Name of the CloudWatch metric alarm."
  type        = string
}

variable "alarm_description" {
  description = "Description of the CloudWatch metric alarm."
  type        = string
}

variable "comparison_operator" {
  description = "CloudWatch alarm comparison operator."
  type        = string
  default     = "GreaterThanThreshold"
}

variable "evaluation_periods" {
  description = "Number of periods over which data is compared to the threshold."
  type        = number
  default     = 1
}

variable "period" {
  description = "Alarm period in seconds."
  type        = number
  default     = 60
}

variable "statistic" {
  description = "Statistic to apply to the metric."
  type        = string
  default     = "Sum"
}

variable "threshold" {
  description = "Alarm threshold."
  type        = number
  default     = 0
}

variable "treat_missing_data" {
  description = "How CloudWatch treats missing data for this alarm."
  type        = string
  default     = "notBreaching"
}

variable "sns_topic_name" {
  description = "Name of the SNS topic used for alarm notifications."
  type        = string
}

variable "email_endpoints" {
  description = "Email addresses subscribed to the SNS alarm topic."
  type        = list(string)
}

variable "tags" {
  description = "Tags to apply to supported resources."
  type        = map(string)
  default     = {}
}
