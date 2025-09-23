#!/bin/bash

echo "Cleaning up..."

kubectl delete -f k8s/ --ignore-not-found=true
kind delete cluster --name hpa-demo

echo "All clean!"