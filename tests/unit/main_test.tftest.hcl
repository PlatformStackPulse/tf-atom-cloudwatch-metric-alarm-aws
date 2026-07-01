# Unit Tests for tf-atom-cloudwatch-metric-alarm-aws
#
# These tests use a mock AWS provider — no real AWS calls are made.
# Assertions target plan-KNOWN values only (tf-label id, output.enabled,
# input pass-throughs). Computed attributes like the alarm arn/id are
# unknown under a mock provider, so we only assert they are null when the
# module is disabled.
#
# Run with:         terraform test -test-directory=tests/unit
# Run verbose:      terraform test -test-directory=tests/unit -verbose

mock_provider "aws" {}

variables {
  # tf-label context
  namespace = "eg"
  stage     = "test"
  name      = "thing"

  # module's own required inputs
  metric_name      = "Errors"
  metric_namespace = "AWS/Lambda"
  threshold        = 5
}

# ---------------------------------------------------------------------------
# Test: module creates the alarm and reports enabled when enabled = true
# ---------------------------------------------------------------------------
run "creates_when_enabled" {
  command = plan

  assert {
    condition     = module.this.id == "eg-test-thing"
    error_message = "tf-label id should be 'eg-test-thing' from namespace/stage/name."
  }

  assert {
    condition     = output.enabled == true
    error_message = "enabled output should be true when the module is enabled."
  }

  assert {
    condition     = length(aws_cloudwatch_metric_alarm.this) == 1
    error_message = "exactly one alarm resource should be planned when enabled."
  }
}

# ---------------------------------------------------------------------------
# Test: module creates nothing when enabled = false
# ---------------------------------------------------------------------------
run "disabled_creates_nothing" {
  command = plan

  variables {
    enabled = false
  }

  assert {
    condition     = length(aws_cloudwatch_metric_alarm.this) == 0
    error_message = "no alarm resource should be planned when enabled = false."
  }

  assert {
    condition     = output.arn == null
    error_message = "arn output should be null when the module is disabled."
  }

  assert {
    condition     = output.enabled == false
    error_message = "enabled output should be false when the module is disabled."
  }
}
