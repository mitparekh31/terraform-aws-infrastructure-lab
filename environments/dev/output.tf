output "selected_region" {
  description = "AWS region selected for this environment"
  value       = var.aws_region
}

output "environment_name" {
  description = "Current environment"
  value       = var.environment
}
