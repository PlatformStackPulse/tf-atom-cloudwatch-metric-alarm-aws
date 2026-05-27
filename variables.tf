variable "alarm_description" {
  description = "Description of the alarm"
  type        = string
  default     = null
}

variable "comparison_operator" {
  description = "Comparison operator (GreaterThanThreshold, LessThanThreshold, etc.)"
  type        = string
  default     = "GreaterThanThreshold"
}

variable "evaluation_periods" {
  description = "Number of periods to evaluate"
  type        = number
  default     = 1
}

variable "metric_name" {
  description = "Name of the metric"
  type        = string
  validation {
    condition     = length(var.metric_name) > 0
    error_message = "metric_name must not be empty."
  }
}

variable "metric_namespace" {
  description = "Namespace of the metric (e.g., AWS/Lambda)"
  type        = string
  validation {
    condition     = length(var.metric_namespace) > 0
    error_message = "namespace must not be empty."
  }
}

variable "period" {
  description = "Period in seconds"
  type        = number
  default     = 300
}

variable "statistic" {
  description = "Statistic (Average, Sum, Maximum, Minimum, SampleCount)"
  type        = string
  default     = "Sum"
}

variable "threshold" {
  description = "Threshold value"
  type        = number
}

variable "treat_missing_data" {
  description = "How to treat missing data (missing, ignore, breaching, notBreaching)"
  type        = string
  default     = "missing"
}

variable "dimensions" {
  description = "Map of dimensions for the metric"
  type        = map(string)
  default     = {}
}

variable "alarm_actions" {
  description = "List of ARNs to notify on alarm"
  type        = list(string)
  default     = []
}

variable "ok_actions" {
  description = "List of ARNs to notify on OK"
  type        = list(string)
  default     = []
}

variable "insufficient_data_actions" {
  description = "List of ARNs to notify on insufficient data"
  type        = list(string)
  default     = []
}
