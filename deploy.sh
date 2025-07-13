#!/bin/bash

RESOURCE_GROUP="bicep-vm-rg"
LOCATION="eastus"

az group create --name $RESOURCE_GROUP --location $LOCATION

az deployment group create \
  --resource-group $RESOURCE_GROUP \
  --template-file main.bicep \
  --parameters @parameters.json
