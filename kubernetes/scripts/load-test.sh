#!/bin/bash

echo "Starting load test..."

# Create results directory with timestamp
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
RESULTS_DIR="results/load_test_${TIMESTAMP}"
mkdir -p "$RESULTS_DIR"

echo "Saving results to: $RESULTS_DIR"

# Setup port-forward
kubectl port-forward svc/php-app-service 8080:80 &
PID=$!
sleep 3

echo "Initial state:"
kubectl get hpa | tee "$RESULTS_DIR/hpa_results.txt"

echo "Load for 2 minutes..."
for i in {1..5}; do
    (while true; do curl -s "http://localhost:8080?load=10" > /dev/null; sleep 1; done) &
done

# Monitor scaling
for i in {1..4}; do
    sleep 30
    echo "$((i*30))s - HPA status:" | tee -a "$RESULTS_DIR/hpa_results.txt"
    kubectl get hpa | tee -a "$RESULTS_DIR/hpa_results.txt"
done

# Stop load
kill $(jobs -p) 2>/dev/null || true

echo "Load stopped. Monitoring scale down..." | tee -a "$RESULTS_DIR/hpa_results.txt"
for i in {1..3}; do
    sleep 60
    echo "${i}min after - HPA status:" | tee -a "$RESULTS_DIR/hpa_results.txt"
    kubectl get hpa | tee -a "$RESULTS_DIR/hpa_results.txt"
done

echo "Test complete!" | tee -a "$RESULTS_DIR/hpa_results.txt"
echo "Results saved in: $RESULTS_DIR/hpa_results.txt"