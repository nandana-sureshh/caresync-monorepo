# CareSync — Architecture

## Deployment Architecture

```
Internet
    |
    v
AWS Application Load Balancer (caresync-alb)
    |  Path-based routing
    |-- /api/auth/*         --> caresync-auth-service:4001
    |-- /api/patients/*     --> caresync-patient-service:4002
    |-- /api/doctors/*      --> caresync-doctor-service:4003
    |-- /api/appointments/* --> caresync-appointment-service:4004
    `-- /*                  --> caresync-frontend-service:8080
         (all inside Kubernetes namespace: caresync)

         |  MongoDB URI (private subnet)
         v
    MongoDB EC2 Instance (private DB subnet — no public IP)
         |-- authdb
         |-- patientdb
         |-- doctordb
         `-- appointmentdb
```

## Services

| Service | Port | Route | Image |
|---|---|---|---|
| auth-service | 4001 | /api/auth | nandana2002/caresync-auth |
| patient-service | 4002 | /api/patients | nandana2002/caresync-patient |
| doctor-service | 4003 | /api/doctors | nandana2002/caresync-doctor |
| appointment-service | 4004 | /api/appointments | nandana2002/caresync-appointment |
| frontend | 8080 | / | nandana2002/caresync-frontend |

## MongoDB Architecture

- **Local (docker-compose):** ONE shared mongo:7 container. DNS: `mongo`
- **EKS (production):** ONE external MongoDB EC2 in private DB subnet. Only EKS worker node SG can access port 27017.

## Two-Repo Split

```
terraform-infra-repo/   <-- Creates AWS infrastructure (VPC, EKS, MongoDB EC2)
caresync/               <-- Deploys application workloads into EKS (this repo)
```

## Security

- All containers run as non-root (uid 1000 Node.js, uid 101 nginx)
- MongoDB EC2 has no public IP
- JWT_SECRET stored in Kubernetes Secret, not ConfigMap
