# Application Setup Reference

## Environment Variables

### Auth Service
| Variable | Value (EKS) |
|---|---|
| PORT | 4001 |
| NODE_ENV | production |
| MONGO_URI | from ConfigMap (AUTH_MONGO_URI) |
| JWT_SECRET | from Secret (caresync-secrets) |
| JWT_EXPIRES_IN | from ConfigMap |

### Patient/Doctor Services
Same as auth + AUTH_SERVICE_URL from ConfigMap

### Appointment Service
Same as above + PATIENT_SERVICE_URL + DOCTOR_SERVICE_URL from ConfigMap

### Frontend
REACT_APP_* URLs baked in at Docker build time (not runtime)

## Kubernetes Delivery

| Data | Stored In |
|---|---|
| Service URLs, Mongo URIs, NODE_ENV | ConfigMap: caresync-config |
| JWT_SECRET | Secret: caresync-secrets |

```bash
kubectl get configmap caresync-config -n caresync -o yaml
kubectl get secret caresync-secrets -n caresync -o yaml
```

## Health Endpoints

All backend services return: {"status":"ok","service":"<name>"}

```bash
curl http://localhost:4001/health
curl http://localhost:4002/health
curl http://localhost:4003/health
curl http://localhost:4004/health
```

## Docker Hub Images

| Service | Image |
|---|---|
| auth | nandana2002/caresync-auth:latest |
| patient | nandana2002/caresync-patient:latest |
| doctor | nandana2002/caresync-doctor:latest |
| appointment | nandana2002/caresync-appointment:latest |
| frontend | nandana2002/caresync-frontend:latest |
