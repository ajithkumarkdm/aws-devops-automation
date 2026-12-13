# AWS DevOps Automation Project

An end-to-end DevOps project demonstrating infrastructure provisioning, configuration management, containerization, CI/CD automation, Kubernetes deployment, and monitoring.

## Project Overview

This project automates the deployment of a containerized web application using AWS, Terraform, Ansible, Docker, GitHub Actions, Kubernetes, Prometheus, and Grafana.

It demonstrates practical DevOps workflows, including automated infrastructure provisioning, application deployment, container management, Kubernetes self-healing, rolling updates, rollback, and resource monitoring.

## Architecture

```mermaid
flowchart TD
    A[Developer] --> B[GitHub Repository]
    B --> C[GitHub Actions CI]
    C --> D[Build Docker Image]
    D --> E[GitHub Container Registry]
    E --> F[Self-hosted Runner on Public EC2]
    F --> G[Private EC2]
    G --> H[Docker Compose]
    H --> I[Nginx Web Application]
    J[Terraform] --> K[AWS VPC Infrastructure]
    L[Ansible] --> G
    M[Kubernetes Cluster - VMware] --> N[Application Deployment]
    N --> O[Prometheus]
    O --> P[Grafana Dashboards and Alerts]
```

## Technologies Used

| Category | Tools |
|---|---|
| Cloud Platform | AWS |
| Infrastructure as Code | Terraform |
| Configuration Management | Ansible |
| Operating System | Ubuntu Linux |
| Containerization | Docker |
| Container Orchestration | Kubernetes |
| CI/CD | GitHub Actions |
| Container Registry | GitHub Container Registry |
| Monitoring | Prometheus |
| Visualization and Alerts | Grafana |
| Version Control | Git and GitHub |
| Application Server | Nginx |

## AWS Infrastructure

Provisioned AWS infrastructure using Terraform.

- Created a custom VPC with CIDR `10.0.0.0/16`.
- Created two public subnets and two private subnets across two Availability Zones.
- Configured Internet Gateway and route tables.
- Configured NAT Gateway for private subnet outbound internet access.
- Created security groups with restricted SSH access.
- Launched a public EC2 instance for administration and automation.
- Launched a private EC2 instance for application hosting.

### Network Design

| Resource | Configuration |
|---|---|
| VPC | 10.0.0.0/16 |
| Public Subnet 1 | 10.0.1.0/24 |
| Public Subnet 2 | 10.0.2.0/24 |
| Private Subnet 1 | 10.0.3.0/24 |
| Private Subnet 2 | 10.0.4.0/24 |
| Application Server | Private EC2 |
| Administration Server | Public EC2 |

## Configuration Management with Ansible

Used Ansible from the public EC2 instance to configure the private EC2 server.

Tasks automated:

- Updated Ubuntu package cache.
- Installed Docker.
- Started Docker service.
- Enabled Docker at system startup.
- Verified connectivity using Ansible ping.

## Docker Application Deployment

Containerized the Nginx web application using Docker.

Used Docker Compose to deploy:

- Nginx web application.
- Redis service.
- Container health checks.
- Restart policies.
- Application port mapping.

The application was successfully tested from both the private EC2 instance and the public EC2 instance.

## CI/CD Pipeline with GitHub Actions

Implemented automated Docker image build and publishing using GitHub Actions.

Pipeline:

1. Developer pushes changes to GitHub.
2. GitHub Actions checks out the repository.
3. Docker image is built.
4. Image is pushed to GitHub Container Registry.
5. Deployment workflow runs on a self-hosted runner.
6. Runner connects to the private EC2 instance through SSH.
7. Docker Compose pulls the latest image and updates the application.

**Container image:**

`ghcr.io/ajithkumarkdm/aws-devops-automation:latest`

## Kubernetes Deployment

Deployed the application to a Kubernetes cluster running on VMware Ubuntu virtual machines.

Implemented:

- Dedicated namespace: `devops-project`
- Kubernetes Deployment.
- Four application replicas.
- NodePort Service.
- Readiness and liveness probes.
- CPU and memory resource requests and limits.
- Horizontal replica scaling.
- Pod self-healing.
- Rolling updates.
- Rollback to the previous application version.

### Kubernetes Verification

Successfully tested:

- Four application pods running.
- Application access through NodePort `30080`.
- Automatic pod recreation after deleting a pod.
- Rolling update using a new Nginx image.
- Rollback to the original application image.

## Monitoring with Prometheus and Grafana

Installed the Prometheus and Grafana monitoring stack using Helm.

Configured:

- Prometheus for metrics collection.
- Grafana for monitoring dashboards.
- Kubernetes node and pod monitoring.
- Metrics Server for `kubectl top` commands.
- CPU usage alert rule.
- Memory usage alert rule.

Verified node and pod metrics using:

```bash
kubectl top nodes
kubectl top pods -n devops-project
```

## Repository Structure

```text
aws-devops-automation/
│
├── .github/
│   └── workflows/
│       ├── terraform-ci.yml
│       ├── docker-ci.yml
│       └── deploy.yml
│
├── ansible/
│
├── docker/
│
├── kubernetes/
│
├── monitoring/
│
├── terraform/
│
├── .gitignore
└── README.md
```

## Prerequisites

- AWS account
- Terraform
- Ansible
- Docker and Docker Compose
- Git and GitHub account
- Ubuntu Linux
- Kubernetes cluster
- Helm
- Prometheus and Grafana

## Important Commands

### Terraform

```bash
cd terraform
terraform init
terraform fmt -check
terraform validate
terraform plan
terraform apply
```

### Ansible

```bash
ansible -i inventory webservers -m ping
ansible-playbook -i inventory docker-install.yml
```

### Docker Compose

```bash
docker compose up -d
docker compose ps
docker compose logs
```

### Kubernetes

```bash
kubectl get nodes
kubectl get pods -n devops-project
kubectl get services -n devops-project
kubectl top nodes
kubectl top pods -n devops-project
```

### Helm

```bash
helm list -n monitoring
kubectl get pods -n monitoring
```

## Skills Demonstrated

- AWS cloud infrastructure management.
- Terraform infrastructure automation.
- Ansible configuration management.
- Linux administration and troubleshooting.
- Docker image creation and container management.
- GitHub Actions CI/CD pipeline implementation.
- Private EC2 deployment through a bastion host.
- Kubernetes application deployment and orchestration.
- Kubernetes self-healing and rollback.
- Prometheus metrics monitoring.
- Grafana dashboards and alert configuration.

## Project Screenshots

## Project Architecture

![AWS DevOps Architecture](screenshots/architecture.png)

### AWS Infrastructure
![AWS VPC](screenshots/aws-vpc.png)

### GitHub Actions CI/CD
![GitHub Actions](screenshots/github-actions.png)

### Docker Compose
![Docker Compose](screenshots/docker-compose.png)

### Kubernetes Deployment
![Kubernetes](screenshots/kubernetes-pods.png)

### Grafana Dashboard
![Grafana Dashboard](screenshots/grafana-dashboard.png)

### Grafana Alerts
![Grafana Alerts](screenshots/grafana-alerts.png)

## Security and Cost Considerations

- SSH access should be restricted to trusted IP addresses.
- Never commit AWS credentials, private SSH keys, Terraform state files, or secrets to GitHub.
- Use GitHub Secrets and appropriate IAM permissions for automation.
- The local Kubernetes practice cluster uses a kubelet TLS verification workaround for Metrics Server; this is not recommended for production.
- NAT Gateway, Elastic IP, and running EC2 instances can incur AWS charges. Review and clean up resources when testing is complete.

## Author

**Ajith Kumar**

Aspiring Cloud & DevOps Engineer

GitHub: https://github.com/ajithkumardm

LinkedIn: https://linkedin.com/in/ajithkumar7

Location: Chennai, Tamil Nadu, India

---

*This project was developed as a hands-on learning project to practice real-world AWS, DevOps automation, CI/CD, Kubernetes, and monitoring workflows.*