# Monitoring Terraform Module

This module sets up a complete monitoring stack (Prometheus, Grafana, Alertmanager, Node Exporter, and kube-state-metrics) inside an EKS cluster using the official community Helm chart `kube-prometheus-stack`.

## Prerequisites

- Terraform >= 1.0
- A configured Kubernetes provider
- A configured Helm provider

## Usage

```hcl
module "monitoring" {
  source = "../../modules/monitoring"

  namespace              = "monitoring"
  grafana_admin_password = "super-secret-password"
  grafana_service_type   = "ClusterIP"
  prometheus_service_type = "ClusterIP"

  additional_values = {
    grafana = {
      persistence = {
        enabled = true
        size    = "10Gi"
      }
    }
  }
}
```

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| `namespace` | Kubernetes namespace to deploy the monitoring stack | `string` | `"monitoring"` | no |
| `release_name` | Helm release name for the Prometheus stack | `string` | `"kube-prometheus-stack"` | no |
| `chart_version` | Version of the kube-prometheus-stack Helm chart to deploy | `string` | `"61.3.0"` | no |
| `grafana_admin_password` | Admin password for Grafana dashboard access | `string` | `"admin"` | no |
| `grafana_service_type` | Service type for Grafana (e.g. ClusterIP, NodePort, LoadBalancer) | `string` | `"ClusterIP"` | no |
| `prometheus_service_type` | Service type for Prometheus (e.g. ClusterIP, NodePort, LoadBalancer) | `string` | `"ClusterIP"` | no |
| `enable_grafana` | Enable deployment of Grafana dashboard | `bool` | `true` | no |
| `enable_alertmanager` | Enable deployment of Alertmanager | `bool` | `true` | no |
| `enable_node_exporter` | Enable deployment of Prometheus Node Exporter | `bool` | `true` | no |
| `enable_kube_state_metrics` | Enable deployment of kube-state-metrics | `bool` | `true` | no |
| `additional_values` | Additional values to override in the kube-prometheus-stack Helm chart | `any` | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| `namespace` | The namespace where the monitoring stack is deployed |
| `release_name` | The Helm release name for the monitoring stack |
| `grafana_service_name` | The name of the Grafana Kubernetes Service |
| `prometheus_service_name` | The name of the Prometheus Kubernetes Service |
| `grafana_admin_password` | The admin password configured for Grafana (sensitive) |
| `grafana_port_forward_command` | Command to port-forward Grafana dashboard |
| `prometheus_port_forward_command` | Command to port-forward Prometheus dashboard |
