# EKS Cluster Setup Guide

## Install Required Tools

### AWS CLI
```bash
curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip"
unzip awscliv2.zip && sudo ./aws/install
aws --version
```

### kubectl
```bash
curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl"
chmod +x kubectl && sudo mv kubectl /usr/local/bin/
kubectl version --client
```

### Helm 3
```bash
curl https://raw.githubusercontent.com/helm/helm/main/scripts/get-helm-3 | bash
helm version
```

### eksctl (optional)
```bash
curl --silent --location "https://github.com/weaveworks/eksctl/releases/latest/download/eksctl_$(uname -s)_amd64.tar.gz" | tar xz -C /tmp
sudo mv /tmp/eksctl /usr/local/bin
eksctl version
```

## Connect kubectl to EKS

```bash
aws configure
aws eks update-kubeconfig --region ap-south-1 --name caresync-cluster
kubectl get nodes    # Should show Ready nodes
```

## Install AWS Load Balancer Controller

See ingress-alb-guide.md

## Deploy Application

```bash
chmod +x scripts/deploy.sh
./scripts/deploy.sh latest
```
