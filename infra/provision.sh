#!/bin/bash

# Configuration
RESOURCE_GROUP="rg-demo"
LOCATION="norwayeast"

# Step 1: Create the Resource Group
echo "Creating resource group: $RESOURCE_GROUP in $LOCATION..."
az group create \
  --name $RESOURCE_GROUP \
  --location $LOCATION

# Step 2: Provision infrastructure with Bicep
echo "Provisioning infrastructure..."
az deployment group create \
  --resource-group $RESOURCE_GROUP \
  --parameters main.bicepparam \
  --parameters adminPublicKey=@~/.ssh/id_rsa.pub
