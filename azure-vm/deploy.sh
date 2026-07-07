#!/usr/bin/env bash
# Deploys the same Windows VM lab using plain Azure CLI commands
# (no Bicep) as an alternative to main.bicep.
set -euo pipefail

RESOURCE_GROUP="rg-vm-lab"
LOCATION="eastus"
VM_NAME="vm-lab"
ADMIN_USERNAME="azureuser"

echo "Log in and select subscription if needed:"
az login

echo "Creating resource group..."
az group create --name "$RESOURCE_GROUP" --location "$LOCATION"

echo "Creating VM (you'll be prompted for the admin password)..."
az vm create \
  --resource-group "$RESOURCE_GROUP" \
  --name "$VM_NAME" \
  --image "MicrosoftWindowsServer:WindowsServer:2022-datacenter-azure-edition:latest" \
  --size "Standard_B2s" \
  --admin-username "$ADMIN_USERNAME" \
  --admin-password-prompt \
  --public-ip-sku Standard

echo "Opening RDP (3389)..."
az vm open-port --resource-group "$RESOURCE_GROUP" --name "$VM_NAME" --port 3389 --priority 900

echo "Public IP:"
az vm show -g "$RESOURCE_GROUP" -n "$VM_NAME" --show-details --query publicIps -o tsv

echo "To delete everything when done:"
echo "az group delete --name $RESOURCE_GROUP --yes --no-wait"
