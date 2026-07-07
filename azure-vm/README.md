# Azure Virtual Machine — Provisioning

Provisions a Windows Virtual Machine on Azure, either via the Bicep template
in this folder or the equivalent Azure CLI commands.

## What's a VM, and why use one

A Virtual Machine is a software-based computer that runs its own OS on top
of virtualized hardware. Common uses: hosting applications/websites,
testing, development sandboxes, and disaster recovery — without owning
physical hardware.

Azure VMs specifically give you:
- Scalable, pay-as-you-go compute
- A choice of OS image, size, and region
- Built-in networking (public IP, NSG rules) and managed disks

## Option A — Deploy with Bicep (recommended)

```bash
az login
az group create --name rg-vm-lab --location eastus

az deployment group create \
  --resource-group rg-vm-lab \
  --template-file main.bicep \
  --parameters adminUsername=azureuser adminPassword='<set-a-strong-password>'
```

`main.bicep` creates: a resource group-scoped VNet + subnet, a public IP,
an NSG allowing RDP (3389), a NIC, and the VM itself (Standard_B2s,
Windows Server 2022).

## Option B — Deploy with the Azure CLI directly

```bash
./deploy.sh
```

See `deploy.sh` — it runs the equivalent `az vm create` command with the
same networking/security defaults as the Bicep template.

## Connecting

Once deployed, connect over RDP using the admin credentials you set:

```bash
az vm show -g rg-vm-lab -n vm-lab --show-details --query publicIps -o tsv
```

Use the returned IP in Remote Desktop Connection (Windows) or an RDP
client, accept the certificate warning, and sign in.

## Cleanup

Always tear down lab resources to avoid ongoing charges:

```bash
az group delete --name rg-vm-lab --yes --no-wait
```

## Notes on security

- Don't leave RDP (3389) open to `0.0.0.0/0` in anything beyond a
  short-lived lab — restrict the NSG rule to your own IP.
- Prefer SSH keys over passwords where the OS allows it (Linux VMs).
- Rotate/delete the admin credentials once the lab is torn down.
