# AWS CloudWatch Log Alarm Email Module

This module creates a CloudWatch Logs metric filter, a CloudWatch metric alarm, an SNS topic, and email subscriptions for alarm notifications.

It is intended for low-volume operational alerts where a specific log marker should notify support immediately.

## What This Module Creates

- 1 CloudWatch Logs metric filter
- 1 CloudWatch metric alarm
- 1 SNS topic
- 1 or more SNS email subscriptions

## Usage

```hcl
module "submission_metrics_after_s3_failed_alarm" {
  source = "git::ssh://git@github.com:karoosoftware/cloudwatch_log_alarm_email.git?ref=v1.0.0"

  metric_filter_name = "margana-submission-metrics-after-s3-failed-preprod"
  log_group_name     = "/aws/lambda/lambda-submission-preprod"
  filter_pattern     = "\"commit_metrics_after_s3_failed\""

  metric_name      = "CommitMetricsAfterS3Failed"
  metric_namespace = "Margana/Submission"

  alarm_name        = "margana-submission-metrics-after-s3-failed-preprod"
  alarm_description = "Submission payload was committed to S3, but derived metrics processing failed."

  sns_topic_name  = "margana-support-alerts-preprod"
  email_endpoints = ["support@margana.co.uk"]

  tags = {
    Environment = "preprod"
    Application = "Margana"
  }
}
```

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|----------|
| `metric_filter_name` | Name of the CloudWatch Logs metric filter | `string` | n/a | yes |
| `log_group_name` | Name of the CloudWatch Logs log group to scan | `string` | n/a | yes |
| `filter_pattern` | CloudWatch Logs filter pattern that emits the metric | `string` | n/a | yes |
| `metric_name` | Name of the custom CloudWatch metric | `string` | n/a | yes |
| `metric_namespace` | Namespace of the custom CloudWatch metric | `string` | n/a | yes |
| `metric_value` | Metric value emitted for each matching log event | `number` | `1` | no |
| `alarm_name` | Name of the CloudWatch metric alarm | `string` | n/a | yes |
| `alarm_description` | Description of the CloudWatch metric alarm | `string` | n/a | yes |
| `comparison_operator` | CloudWatch alarm comparison operator | `string` | `GreaterThanThreshold` | no |
| `evaluation_periods` | Number of periods over which data is compared to the threshold | `number` | `1` | no |
| `period` | Alarm period in seconds | `number` | `60` | no |
| `statistic` | Statistic to apply to the metric | `string` | `Sum` | no |
| `threshold` | Alarm threshold | `number` | `0` | no |
| `treat_missing_data` | How CloudWatch treats missing data | `string` | `notBreaching` | no |
| `sns_topic_name` | Name of the SNS topic used for alarm notifications | `string` | n/a | yes |
| `email_endpoints` | Email addresses subscribed to the SNS alarm topic | `list(string)` | n/a | yes |
| `tags` | Tags to apply to supported resources | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| `alarm_name` | Name of the CloudWatch metric alarm |
| `alarm_arn` | ARN of the CloudWatch metric alarm |
| `metric_filter_name` | Name of the CloudWatch Logs metric filter |
| `sns_topic_name` | Name of the SNS topic used for alarm notifications |
| `sns_topic_arn` | ARN of the SNS topic used for alarm notifications |

## Operational Notes

SNS email subscriptions require recipient confirmation. After the module is applied, AWS sends a confirmation email to each address in `email_endpoints`; alerts will not be delivered until the subscription is confirmed.

## Release Process

- Update the root `VERSION` file in the same change that should be released, using semantic versioning such as `1.0.1`, `1.1.0`, or `2.0.0`.
- Push the change to `develop` and let the `terraform-validate` workflow pass.
- Open a pull request from `develop` to `main` and let the `terraform-validate` workflow pass again.
- Merge the pull request to `main`.
- Pushing to `main` triggers the automated release workflow, which:
  - reads `VERSION`,
  - checks that tag `v<VERSION>` does not already exist,
  - creates and pushes the tag,
  - creates the GitHub release automatically.
- If `VERSION` has not been updated and the tag already exists, validation and release will fail.
- Consume released versions from other Terraform repos by pinning the module source with the released tag.

## Prerequisites

- Terraform 1.5+
- AWS provider configured in the root module
- IAM permissions to create CloudWatch log metric filters, CloudWatch alarms, SNS topics, and SNS subscriptions
