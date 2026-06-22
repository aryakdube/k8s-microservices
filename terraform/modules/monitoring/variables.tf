variable "namespace" {
  type        = string
  description = "Kubernetes namespace to deploy the monitoring stack"
  default     = "monitoring"
}

variable "release_name" {
  type        = string
  description = "Helm release name for the Prometheus stack"
  default     = "kube-prometheus-stack"
}

variable "chart_version" {
  type        = string
  description = "Version of the kube-prometheus-stack Helm chart to deploy"
  default     = "61.3.0"
}

variable "grafana_admin_password" {
  type        = string
  description = "Admin password for Grafana dashboard access"
  default     = "admin"
  sensitive   = true
}

variable "grafana_service_type" {
  type        = string
  description = "Service type for Grafana (e.g. ClusterIP, NodePort, LoadBalancer)"
  default     = "ClusterIP"
}

variable "prometheus_service_type" {
  type        = string
  description = "Service type for Prometheus (e.g. ClusterIP, NodePort, LoadBalancer)"
  default     = "ClusterIP"
}

variable "enable_grafana" {
  type        = bool
  description = "Enable deployment of Grafana dashboard"
  default     = true
}

variable "enable_alertmanager" {
  type        = bool
  description = "Enable deployment of Alertmanager"
  default     = true
}

variable "enable_node_exporter" {
  type        = bool
  description = "Enable deployment of Prometheus Node Exporter"
  default     = true
}

variable "enable_kube_state_metrics" {
  type        = bool
  description = "Enable deployment of kube-state-metrics"
  default     = true
}

variable "additional_values" {
  type        = any
  description = "Additional values to override in the kube-prometheus-stack Helm chart"
  default     = {}
}
