#!/bin/bash
set -e

echo "=== Step 4: Setup Access ==="
export KUBECONFIG=/etc/rancher/k3s/k3s.yaml

# Get ingress details
INGRESS_IP=$(kubectl get svc -n istio-system istio-ingressgateway -o jsonpath='{.status.loadBalancer.ingress[0].ip}')
if [ -z "$INGRESS_IP" ]; then
    INGRESS_IP=$(hostname -I | awk '{print $1}')
fi
PORT=$(kubectl get svc -n istio-system istio-ingressgateway -o jsonpath='{.spec.ports[?(@.name=="http2")].nodePort}')

echo "Kubeflow available at: http://$INGRESS_IP:$PORT"
echo "Default login: user@example.com / 12341234"

# Port-forward for immediate access
echo "Starting port-forward (Ctrl+C to stop):"
kubectl port-forward svc/istio-ingressgateway -n istio-system 8080:80 &
PF_PID=$!
echo "Access Kubeflow at http://localhost:8080"
echo "Port-forward PID: $PF_PID"
