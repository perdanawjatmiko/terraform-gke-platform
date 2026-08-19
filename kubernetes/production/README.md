# Production Kubernetes Bootstrap

Traffic path:

```text
Internet -> Public IP -> NGINX Ingress Controller -> LMS Service -> LMS Pods
```

Install or upgrade NGINX Ingress Controller:

```bash
helm repo add ingress-nginx https://kubernetes.github.io/ingress-nginx
helm repo update
helm upgrade --install ingress-nginx ingress-nginx/ingress-nginx \
  --namespace ingress-nginx \
  --create-namespace \
  --values kubernetes/production/ingress-nginx/values.yaml
```

Apply LMS Service and Ingress:

```bash
kubectl apply -f kubernetes/production/lms/service.yaml
kubectl apply -f kubernetes/production/lms/ingress.yaml
```

Replace `lms.example.com` in `lms/ingress.yaml` with the production LMS domain before pointing DNS at the NGINX LoadBalancer IP.
