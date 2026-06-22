terraform {
  required_version = ">= 1.0"
  required_providers {
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = ">= 2.0"
    }
    helm = {
      source  = "hashicorp/helm"
      version = ">= 2.0"
    }
  }
}

resource "kubernetes_namespace" "monitoring" {
  metadata {
    name = var.namespace
  }
}

resource "helm_release" "prometheus_stack" {
  name       = var.release_name
  repository = "https://prometheus-community.github.io/helm-charts"
  chart      = "kube-prometheus-stack"
  version    = var.chart_version
  namespace  = kubernetes_namespace.monitoring.metadata[0].name

  values = [
    yamlencode({
      grafana = {
        enabled       = var.enable_grafana
        adminPassword = var.grafana_admin_password
        service = {
          type = var.grafana_service_type
        }
      }
      alertmanager = {
        enabled = var.enable_alertmanager
      }
      prometheus = {
        prometheusSpec = {
          podMonitorSelectorNilUsesHelmValues     = false
          serviceMonitorSelectorNilUsesHelmValues = false
        }
        service = {
          type = var.prometheus_service_type
        }
      }
      # To support different versions of the kube-prometheus-stack chart, 
      # we specify both subchart-style and legacy-style boolean flags
      nodeExporter = {
        enabled = var.enable_node_exporter
      }
      prometheus-node-exporter = {
        enabled = var.enable_node_exporter
      }
      kubeStateMetrics = {
        enabled = var.enable_kube_state_metrics
      }
      kube-state-metrics = {
        enabled = var.enable_kube_state_metrics
      }
    }),
    yamlencode(var.additional_values)
  ]
}
