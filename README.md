# CareSync — Healthcare Appointment Platform

A microservices-based healthcare appointment management system deployed on
Amazon EKS using Helm and AWS Application Load Balancer.

---

## Architecture

- **4 Node.js microservices** — auth, patient, doctor, appointment
- **1 React frontend** — served by nginx (unprivileged)
- **1 external MongoDB** — EC2 in private subnet, no public access
- **Kubernetes (EKS)** — all services run as ClusterIP
- **AWS ALB** — single external entry point via path-based routing

See [docs/architecture.md](docs/architecture.md) for the full diagram.

---

## Repository Structure

```
caresync/
├── services/
│   ├── auth-service/         # Node.js — port 4001
│   ├── patient-service/      # Node.js — port 4002
│   ├── doctor-service/       # Node.js — port 4003
│   ├── appointment-service/  # Node.js — port 4004
│   └── frontend/             # React + nginx — port 8080
├── helm/
│   ├── caresync-config/      # Namespace + ConfigMap + Secret
│   ├── auth/                 # Auth service Helm chart
│   ├── patient/              # Patient service Helm chart
│   ├── doctor/               # Doctor service Helm chart
│   ├── appointment/          # Appointment service Helm chart
│   ├── frontend/             # Frontend Helm chart
│   └── ingress/              # AWS ALB Ingress chart
├── scripts/
│   ├── build-images.sh       # Build + push all Docker images
│   ├── deploy.sh             # Deploy full stack to EKS
│   ├── destroy.sh            # Tear down everything
│   └── health-check.sh       # Check cluster health
├── docs/                     # Full documentation (10 guides)
├── docker-compose.yml        # Local development stack
├── .gitignore
└── LICENSE
```

---

## Quick Start — Local Development

```bash
# Start the full stack locally
docker-compose up --build

# Access the application
open http://localhost:8080
```

See [docs/local-development.md](docs/local-development.md) for more details.

---

## Deployment to EKS

### Prerequisites
- Terraform infra applied (EKS cluster + MongoDB EC2 provisioned)
- `kubectl` connected to EKS
- AWS Load Balancer Controller installed
- Docker images pushed to Docker Hub

### 1. Update MongoDB URIs

Edit `helm/caresync-config/values.yaml`:
```yaml
config:
  authMongoUri: "mongodb://<mongodb-private-ip>:27017/authdb"
  # ... other services
secrets:
  jwtSecret: "your-strong-secret"
```

### 2. Build and Push Images

```bash
chmod +x scripts/build-images.sh
./scripts/build-images.sh latest
```

### 3. Deploy

```bash
chmod +x scripts/deploy.sh
./scripts/deploy.sh latest
```

### 4. Get Application URL

```bash
kubectl get ingress caresync-ingress -n caresync
# Wait 2-3 minutes for ALB to provision
```

---

## Documentation

| Guide | Description |
|---|---|
| [architecture.md](docs/architecture.md) | System design and service map |
| [local-development.md](docs/local-development.md) | Run with docker-compose |
| [docker-guide.md](docs/docker-guide.md) | Build and push Docker images |
| [helm-guide.md](docs/helm-guide.md) | Helm chart reference |
| [terraform-setup.md](docs/terraform-setup.md) | Infrastructure provisioning |
| [cluster-setup.md](docs/cluster-setup.md) | EKS connection and tool setup |
| [ingress-alb-guide.md](docs/ingress-alb-guide.md) | AWS ALB Controller install |
| [deployment-flow.md](docs/deployment-flow.md) | Full step-by-step deployment |
| [application-setup.md](docs/application-setup.md) | Environment variables reference |
| [troubleshooting.md](docs/troubleshooting.md) | Common issues and fixes |

---

## Tech Stack

| Layer | Technology |
|---|---|
| Backend | Node.js + Express + Mongoose |
| Frontend | React 18 + nginx-unprivileged |
| Database | MongoDB 7 (external EC2) |
| Containers | Docker (multi-stage, non-root) |
| Orchestration | Kubernetes (Amazon EKS) |
| Package Manager | Helm 3 |
| Load Balancer | AWS ALB (via Ingress Controller) |
| Infrastructure | Terraform (separate repo) |
