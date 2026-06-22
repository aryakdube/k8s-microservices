variable "repository_names" {
  type        = list(string)
  description = "List of ECR repository names to create"
  default = [
    "frontend",
    "cartservice",
    "checkoutservice",
    "paymentservice",
    "shippingservice",
    "emailservice",
    "productcatalogservice",
    "currencyservice"
  ]
}

variable "environment" {
  type        = string
  description = "Environment name (e.g. dev)"
}
