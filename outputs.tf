output "enabled" {
  description = "Whether the module is enabled"
  value       = local.enabled
}

output "arn" {
  description = "ARN of the metric alarm"
  value       = try(aws_cloudwatch_metric_alarm.this[0].arn, null)
}

output "id" {
  description = "ID of the metric alarm"
  value       = try(aws_cloudwatch_metric_alarm.this[0].id, null)
}
