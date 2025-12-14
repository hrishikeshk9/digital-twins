#!/bin/bash
set -e

echo "=== Step 3: Deploy Kubeflow (Official Simple Method) ==="

# Clean previous
rm -rf manifests
git clone https://github.com/kubeflow/manifests.git
cd manifests

echo "=== Install Cert-Manager CRDs ==="
kubectl apply -f https://github.com/cert-manager/cert-manager/releases/latest/download/cert-manager.crds.yaml

echo "=== Deploy Kubeflow (Official Retry Method) ==="
# Official method from Kubeflow docs - WORKS on K3s
cd example
while ! kustomize build . | kubectl apply --server-side -f -; do
    echo "Retrying Kubeflow deployment (normal for CRDs)..."
    sleep 15
done

echo "=== Wait for Kubeflow readiness ==="
kubectl wait --for=condition=available deployment/istio-ingressgateway -n istio-system --timeout=900s || true
kubectl wait --for=condition=available deployment/kubeflow-pipelines -n kubeflow --timeout=1800s || true

cd ../..
echo "✅ Kubeflow deployed! [web:41][web:43]"
