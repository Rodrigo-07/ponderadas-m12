#!/bin/bash

echo "HPA - PHP App"

# Create kind cluster
echo "Creating cluster..."
kind create cluster --name hpa-demo

# Build and load image
echo "Building image..."
docker build -t php-hpa-demo:latest .
kind load docker-image php-hpa-demo:latest --name hpa-demo

echo "Deploying app..."
kubectl apply -f k8s/metrics-server.yaml
kubectl apply -f k8s/
kubectl wait --for=condition=Available deployment/php-app --timeout=300s

echo "Setup complete!"
echo ""