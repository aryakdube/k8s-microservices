output "repository_urls" {
  value       = { for k, v in aws_ecr_repository.repo : k => v.repository_url }
  description = "Map of ECR repository names to their registry URLs"
}
