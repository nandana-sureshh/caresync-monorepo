# Full Deployment Flow

## Order (Critical — do not change)

```
1. terraform apply                    --> VPC, EKS, MongoDB EC2
2. aws eks update-kubeconfig          --> Connect kubectl to cluster
3. Install ALB Controller             --> Required before ingress works
4. ./scripts/build-images.sh latest   --> Push Docker images
5. Update helm/caresync-config/values.yaml (MongoDB IP + JWT secret)
6. helm: caresync-config              --> Namespace + ConfigMap + Secret
7. helm: caresync-auth                --> Auth service
8. helm: caresync-patient             --> Patient service
9. helm: caresync-doctor              --> Doctor service
10. helm: caresync-appointment        --> Appointment service
11. helm: caresync-frontend           --> Frontend
12. helm: caresync-ingress            --> ALB Ingress (creates load balancer)
13. kubectl get ingress               --> Get ALB DNS, wait 2-3 min
```

## Automated (Steps 6-12)
```bash
chmod +x scripts/deploy.sh
./scripts/deploy.sh latest
```

## Get Application URL
```bash
kubectl get ingress caresync-ingress -n caresync
```

## Upgrade a Service
```bash
./scripts/build-images.sh v1.2.0
helm upgrade caresync-auth ./helm/auth --namespace caresync --set image.tag=v1.2.0 --wait
```

## Teardown
```bash
./scripts/destroy.sh
cd terraform-infra-repo && terraform destroy
```
