# Helm Guide

## Charts

| Chart | Release Name | Purpose |
|---|---|---|
| helm/caresync-config | caresync-config | Namespace + ConfigMap + Secret (deploy FIRST) |
| helm/auth | caresync-auth | Auth deployment + ClusterIP service |
| helm/patient | caresync-patient | Patient deployment + ClusterIP service |
| helm/doctor | caresync-doctor | Doctor deployment + ClusterIP service |
| helm/appointment | caresync-appointment | Appointment deployment + ClusterIP service |
| helm/frontend | caresync-frontend | Frontend deployment + ClusterIP service |
| helm/ingress | caresync-ingress | AWS ALB Ingress (deploy LAST) |

## Before Deploying — Update values.yaml

Edit helm/caresync-config/values.yaml:

```yaml
config:
  authMongoUri: "mongodb://<ACTUAL_PRIVATE_IP>:27017/authdb"
  patientMongoUri: "mongodb://<ACTUAL_PRIVATE_IP>:27017/patientdb"
  doctorMongoUri: "mongodb://<ACTUAL_PRIVATE_IP>:27017/doctordb"
  appointmentMongoUri: "mongodb://<ACTUAL_PRIVATE_IP>:27017/appointmentdb"
secrets:
  jwtSecret: "your-strong-secret-here"
```

## Deploy (Automated)

```bash
chmod +x scripts/deploy.sh
./scripts/deploy.sh latest
```

## Deploy (Manual)

```bash
helm upgrade --install caresync-config ./helm/caresync-config --wait
helm upgrade --install caresync-auth ./helm/auth --namespace caresync --set image.tag=latest --wait
helm upgrade --install caresync-patient ./helm/patient --namespace caresync --set image.tag=latest --wait
helm upgrade --install caresync-doctor ./helm/doctor --namespace caresync --set image.tag=latest --wait
helm upgrade --install caresync-appointment ./helm/appointment --namespace caresync --set image.tag=latest --wait
helm upgrade --install caresync-frontend ./helm/frontend --namespace caresync --set image.tag=latest --wait
helm upgrade --install caresync-ingress ./helm/ingress --namespace caresync --wait
```

## Dry Run (no cluster needed)

```bash
helm template caresync-auth ./helm/auth --namespace caresync
helm template caresync-ingress ./helm/ingress --namespace caresync
```

## Useful Commands

```bash
helm list -n caresync                          # List releases
helm history caresync-auth -n caresync         # Release history
helm rollback caresync-auth 1 -n caresync      # Roll back
helm upgrade caresync-auth ./helm/auth --namespace caresync --set image.tag=v1.2.0 --wait
```
