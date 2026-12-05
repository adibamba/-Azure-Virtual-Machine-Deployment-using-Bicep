# Azure Windows VM Deployment with Bicep

A small Bicep template that deploys a Windows Server virtual machine and the network it needs, with a one-command Azure CLI deployment script.

## What it deploys

| Resource | Details |
|---|---|
| Virtual network and subnet | `10.0.0.0/16` with one `10.0.0.0/24` subnet |
| Public IP | Dynamic allocation |
| Network interface | Attached to the subnet and public IP |
| Virtual machine | Windows Server 2019 Datacenter, size `Standard_B1s` |

The resource group is created by `deploy.sh` (Azure CLI), then the template deploys into it.

## Repository layout

```
main.bicep        Template: VNet, public IP, NIC, VM, output vmPublicIP
parameters.json   Parameter values (admin username and password)
deploy.sh         Creates the resource group and runs the deployment
```

## Prerequisites

- An Azure subscription
- [Azure CLI](https://learn.microsoft.com/cli/azure/install-azure-cli) with Bicep (`az bicep install`)
- Bash (Linux, macOS, WSL or Git Bash)

## Quick start

1. Sign in and choose a subscription:

   ```bash
   az login
   az account set --subscription <SUBSCRIPTION_ID>
   ```

2. Set your own admin password. Do not use the placeholder in `parameters.json`, and do not commit a real one. Pass it at deploy time instead:

   ```bash
   read -s -p "VM admin password: " VM_PASSWORD; echo
   ```

3. Deploy:

   ```bash
   az group create --name bicep-vm-rg --location eastus
   az deployment group create \
     --resource-group bicep-vm-rg \
     --template-file main.bicep \
     --parameters adminUsername=azureuser adminPassword="$VM_PASSWORD"
   ```

   Or edit the values and run `./deploy.sh`.

4. Check the result:

   ```bash
   az vm list -g bicep-vm-rg -o table
   az network public-ip show -g bicep-vm-rg -n myPublicIP --query ipAddress -o tsv
   ```

## Clean up

```bash
az group delete --name bicep-vm-rg --yes --no-wait
```

## Parameters

| Parameter | Type | Description |
|---|---|---|
| `location` | string | Defaults to the resource group's location |
| `adminUsername` | string | Local administrator name |
| `adminPassword` | secure string | Local administrator password (marked `@secure()`, not logged in deployment output) |

## Security notes

- `parameters.json` ships with a **placeholder** password. Replace it, or pass the password on the command line as shown above.
- The template does not create a network security group. Add one that allows RDP (TCP 3389) only from your own IP before using this beyond a short lab.
- For anything beyond a demo, read the password from Azure Key Vault and prefer Azure Bastion or just-in-time access over a public IP.

## Limitations and roadmap

- [ ] Add a network security group with a restricted RDP rule
- [ ] Move to a Standard SKU, static public IP (Basic SKU public IPs are being retired by Azure) and update the API versions
- [ ] Read the admin password from Key Vault
- [ ] Add `az bicep build` and what-if checks in a GitHub Actions workflow

## Learn more

- [Bicep documentation](https://learn.microsoft.com/azure/azure-resource-manager/bicep/)
- [Azure CLI documentation](https://learn.microsoft.com/cli/azure/)

## Author

**Abdoulie A. Jallow**: Azure, Microsoft 365 and security engineer · [aajallow.live](https://aajallow.live) · [LinkedIn](https://www.linkedin.com/in/abdoulie-a-j-339ba4226)
