#!/bin/bash
echo "=== Cleanup K3s + Kubeflow ==="
/usr/local/bin/k3s-uninstall.sh
rm -rf manifests ~/.kube kubeflow-k3s-install
echo "Cleaned up successfully."
