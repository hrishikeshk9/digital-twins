#!/bin/bash
set -e

echo "=== Kubeflow on K3s Master Installation Script ==="
echo "This will install K3s + Kubeflow. Estimated time: 30-45 minutes."

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Function to print status
print_status() {
    echo -e "${GREEN}✓ $1${NC}"
}

print_error() {
    echo -e "${RED}✗ $1${NC}"
}

# Run steps sequentially
run_step() {
    local step_num=$1
    local step_name=$2
    local script_file=$3
    
    echo -e "\n${YELLOW}=== Running Step $step_num: $step_name ===${NC}"
    if ./$script_file; then
        print_status "Step $step_num completed successfully"
    else
        print_error "Step $step_num failed"
        exit 1
    fi
}

# Execute all steps
run_step 1 "Prerequisites" "step1_prerequisites.sh"
run_step 2 "Install K3s" "step2_install_k3s.sh"
run_step 3 "Deploy Kubeflow" "step3_deploy_kubeflow.sh"
run_step 4 "Setup Access" "step4_access_setup.sh"

print_status "=== ALL STEPS COMPLETED! ==="
echo "Kubeflow is ready. Check step4_access_setup.sh output for access details."
echo "Verify: kubectl get pods -n kubeflow"
echo ""
echo "To cleanup later: ./cleanup.sh (create if needed)"
