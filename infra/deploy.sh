#!/bin/bash

# Configuration
RESOURCE_GROUP="rg-demo"
LOCATION="norwayeast"

# Step 1: Create the Resource Group
echo "Creating resource group: $RESOURCE_GROUP in $LOCATION..."
az group create \
  --name $RESOURCE_GROUP \
  --location $LOCATION

# Step 2: Deploy the Bicep template
echo "Deploying Bicep template..."
az deployment group create \
  --resource-group $RESOURCE_GROUP \
  --template-file main.bicep
