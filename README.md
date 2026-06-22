# AWS EKS Microservices Boutique

This repository contains the deployment manifests and infrastructure code for hosting the Google Online Boutique microservices demo on Amazon EKS.

## 🚀 Quick Start (Local)

Run the application locally using Docker Compose:
```bash
docker compose up --build
```

## 🏗️ AWS Deployment (Terraform & EKS)

### 1. Provision Infrastructure
Deploy VPC, EKS cluster, ECR registries, and monitoring stack:
```bash
cd terraform/environments/dev
terraform init
terraform apply
```

### 2. Connect to the Cluster
```bash
aws eks update-kubeconfig --region ap-south-1 --name microservices-dev-cluster
```

### 3. Deploy Workloads
Build and push container images to your ECR registries, then apply the manifests:
```bash
# Apply applications
kubectl apply -f k8s/app/

# Deploy AWS ALB Ingress
kubectl apply -f k8s/ingress.yaml

# Apply network security policies
kubectl apply -f k8s/network-policies/
```

## 📁 Repository Structure

* `src/`: Source code and Dockerfiles for the 12 microservices.
* `k8s/`: Kubernetes deployment, service, ingress, and network policy manifests.
* `terraform/`: VPC, EKS, ECR, and monitoring module configurations.
