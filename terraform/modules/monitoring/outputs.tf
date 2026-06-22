output "namespace" {
  value       = kubernetes_namespace.monitoring.metadata[0].name
  description = "The namespace where the monitoring stack is deployed"
}

output "release_name" {
  value       = helm_release.prometheus_stack.name
  description = "The Helm release name for the monitoring stack"
}

output "grafana_service_name" {
  value       = "${var.release_name}-grafana"
  description = "The name of the Grafana Kubernetes Service"
}

output "prometheus_service_name" {
  value       = "prometheus-${var.release_name}-prometheus"
  description = "The name of the Prometheus Kubernetes Service"
}

output "grafana_admin_password" {
  value       = var.grafana_admin_password
  sensitive   = true
  description = "The admin password configured for Grafana"
}

output "grafana_port_forward_command" {
  value       = "kubectl port-forward svc/${var.release_name}-grafana 8080:80 -n ${kubernetes_namespace.monitoring.metadata[0].name}"
  description = "Command to port-forward Grafana dashboard"
}

output "prometheus_port_forward_command" {
  value       = "kubectl port-forward svc/prometheus-${var.release_name}-prometheus 9090:9090 -n ${kubernetes_namespace.monitoring.metadata[0].name}"
  description = "Command to port-forward Prometheus dashboard"
}
