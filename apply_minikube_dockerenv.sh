#!/usr/bin/env bash
set -euo pipefail

minikube start --driver=docker
minikube status

chmod +x apply_minikube_dockerenv.sh
# Force builds into Minikube's Docker daemon
eval "$(minikube -p minikube docker-env)"

IMAGES=("backend:latest" "transactions:latest" "studentportfolio:latest")

for img in "${IMAGES[@]}"; do
  name="${img%%:*}"
  docker build -t "${img}" "./${name}"
done

minikube ssh -- docker images | egrep 'backend|transactions|studentportfolio' || true
kubectl apply -f k8s/
kubectl rollout restart deploy backend transactions studentportfolio

echo "Run minikube service nginx or visit http://$(minikube ip):30080"
