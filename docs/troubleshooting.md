# Troubleshooting Guide

## Pods CrashLoopBackOff
```bash
kubectl describe pod <pod-name> -n caresync
kubectl logs <pod-name> -n caresync
```
| Error | Fix |
|---|---|
| MongoServerError: connect ECONNREFUSED | Wrong Mongo URI in ConfigMap |
| MongoServerSelectionError: timeout | Check MongoDB EC2 security group (port 27017 from EKS SG) |
| JWT_SECRET not defined | caresync-secrets Secret missing — redeploy caresync-config |
| ImagePullBackOff | Push Docker image first |

## ConfigMap/Secret Missing
```bash
kubectl get configmap caresync-config -n caresync
kubectl get secret caresync-secrets -n caresync
# If missing:
helm upgrade --install caresync-config ./helm/caresync-config --wait
```

## ALB Not Provisioned (ADDRESS empty)
```bash
kubectl logs -n kube-system -l app.kubernetes.io/name=aws-load-balancer-controller --tail=50
```
Causes: ALB Controller not installed, IAM role not attached, subnet tags missing (public subnets need tag: kubernetes.io/role/elb=1)

## 503 from ALB
```bash
kubectl get pods -n caresync              # Check all Running+Ready
kubectl describe svc caresync-auth-service -n caresync  # Check selector
kubectl describe ingress caresync-ingress -n caresync   # Check rules
```

## MongoDB Connection Refused
```bash
# Test from inside a pod:
kubectl exec -it <pod-name> -n caresync -- sh
nc -zv <mongodb-private-ip> 27017
```
Fix: Check EC2 SG allows port 27017 from EKS node SG. Check mongod is running on EC2.

## Wrong Frontend API URLs
Rebuild with correct ALB DNS:
```bash
docker build --build-arg REACT_APP_AUTH_URL=http://<ALB-DNS>/api/auth ... -t nandana2002/caresync-frontend:latest ./services/frontend
docker push nandana2002/caresync-frontend:latest
helm upgrade caresync-frontend ./helm/frontend --namespace caresync --set image.tag=latest
```

## General Debug
```bash
kubectl get events -n caresync --sort-by=".lastTimestamp"
kubectl get all -n caresync
kubectl exec -it <pod-name> -n caresync -- sh
```
