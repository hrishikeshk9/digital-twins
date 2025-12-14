#!/bin/bash
set -e

echo "=== Step 2: Install K3s (Permission Fixed) ==="
curl -sfL https://get.k3s.io | K3S_KUBECONFIG_MODE="644" sh -
sudo chmod 644 /etc/rancher/k3s/k3s.yaml

# Create user kubeconfig immediately
mkdir -p ~/.kube
sudo cp /etc/rancher/k3s/k3s.yaml ~/.kube/config
sudo chown $USER:$USER ~/.kube/config
chmod 600 ~/.kube/config
export KUBECONFIG=~/.kube/config
echo 'export KUBECONFIG=~/.kube/config' >> ~/.bashrc

sleep 10
kubectl get nodes
echo "✅ K3s ready with user permissions [web:71][web:72]."
