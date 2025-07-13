# 🖥️ Azure Virtual Machine Deployment using Bicep

This project showcases how to use [Bicep](https://learn.microsoft.com/en-us/azure/azure-resource-manager/bicep/overview) to deploy a fully functional Azure Virtual Machine along with the required network infrastructure.

## 🔧 What it Deploys

- ✅ Resource Group
- ✅ Virtual Network + Subnet
- ✅ Public IP
- ✅ Network Interface
- ✅ Windows Virtual Machine (2019 Datacenter)

## 📁 Project Structure

```
azure-vm-bicep/
├── main.bicep          # Bicep template for deployment
├── parameters.json     # Deployment parameters
├── deploy.sh           # Bash script to deploy resources
└── README.md           # Project documentation
```

## 🚀 How to Deploy

1. **Login to Azure**
   ```bash
   az login
   ```

2. **Run Deployment Script**
   ```bash
   ./deploy.sh
   ```

3. **View Public IP**
   After deployment, the VM's public IP will be printed as output.

## 🔐 Security

- Password is defined securely using `@secure()` in the Bicep template.
- Always use secure secrets management for production.

## 📚 Learn More

- [Bicep Documentation](https://learn.microsoft.com/en-us/azure/azure-resource-manager/bicep/)
- [Azure CLI Documentation](https://learn.microsoft.com/en-us/cli/azure/)
