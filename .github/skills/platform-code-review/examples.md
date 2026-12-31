# Examples for platform rules

Each rule shows code that fails and code that passes. Rule text lives in the platform instruction files.

## Security

**SEC-01 / SEC-02**
```yaml
# Fails
variables:
  sqlPassword: 'P@ss-example-123'
# Passes
variables:
  - group: app-secrets-kv   # variable group linked to Key Vault
```

**SEC-03**
```yaml
# Fails: client secret stored for a service principal
AZURE_CLIENT_SECRET: ${{ secrets.SP_SECRET }}
# Passes: workload identity federation
- uses: azure/login@v2
  with:
    client-id: ${{ vars.AZURE_CLIENT_ID }}
    tenant-id: ${{ vars.AZURE_TENANT_ID }}
    subscription-id: ${{ vars.AZURE_SUBSCRIPTION_ID }}
```

**SEC-04**
```bicep
// Fails: Owner at subscription scope
roleDefinitionId: subscriptionResourceId('Microsoft.Authorization/roleDefinitions', '8e3af657-a8ff-443c-a75c-2fe8c4bcb635')
// Passes: least-privilege role on the resource itself
scope: storageAccount
roleDefinitionId: subscriptionResourceId('Microsoft.Authorization/roleDefinitions', '2a2b9908-6ea1-4ae2-8e65-a410df84e7d1') // Storage Blob Data Reader
```

**SEC-05**
```bicep
// Fails
publicNetworkAccess: 'Enabled'
// Passes
publicNetworkAccess: 'Disabled'
```

## Bicep

**BCP-01**
```bicep
// Fails: no tags
resource sa 'Microsoft.Storage/storageAccounts@2023-05-01' = { name: saName, location: location, ... }
// Passes
resource sa 'Microsoft.Storage/storageAccounts@2023-05-01' = {
  name: saName
  location: location
  tags: { Environment: environment, Owner: owner, CostCenter: costCenter }
  ...
}
```

**BCP-02**
```bicep
// Fails: hand-written storage account when an AVM module exists
resource sa 'Microsoft.Storage/storageAccounts@2023-05-01' = { ... }
// Passes
module sa 'br/public:avm/res/storage/storage-account:0.14.0' = { ... }
```

**BCP-03 / BCP-04 / BCP-05**
```bicep
// Fails
location: 'westeurope'
sku: { name: 'Standard_GRS' }
param owner string
// Passes
@description('Azure region for all resources.')
param location string = resourceGroup().location
@description('Storage redundancy.')
@allowed([ 'Standard_LRS', 'Standard_ZRS' ])
param skuName string = 'Standard_LRS'
```

**BCP-06**
```bicep
// Fails
param adminPassword string = 'example'
// Passes
@secure()
@description('Admin password, passed in from Key Vault.')
param adminPassword string
```

## Pipelines

**PIP-01**
```yaml
# Fails: copies the deployment steps inline
steps:
  - task: AzureCLI@2
    ...
# Passes
extends:
  template: azuredeployment/templates/deploy-bicep.yml
```

**PIP-03**
```yaml
# Fails
- uses: azure/login@main
- task: AzureCLI@latest
# Passes
- uses: azure/login@v2
- task: AzureCLI@2
```

**PIP-04**
```yaml
# Fails: deploys to production with no environment
- stage: DeployProd
  jobs:
    - job: deploy
# Passes
- stage: DeployProd
  jobs:
    - deployment: deploy
      environment: production   # environment has an approval check
```

## PowerShell

**PS-01**
```powershell
# Fails
Get-AzResourceGroup -Name $name
# Passes
try {
    Get-AzResourceGroup -Name $name -ErrorAction Stop
}
catch {
    Write-Error "Could not read resource group $name: $_"
    throw
}
```

**PS-02**
```powershell
# Passes: first lines of the script
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
```

**PS-03**
```powershell
# Passes
function Remove-StaleGroup {
    <#
    .SYNOPSIS
    Removes resource groups tagged as expired.
    .PARAMETER Name
    Name of the resource group.
    #>
    param([string]$Name)
}
```

**PS-04**
```powershell
# Fails
$pw = ConvertTo-SecureString 'example-password' -AsPlainText -Force
# Passes
$pw = (Get-AzKeyVaultSecret -VaultName $vault -Name 'admin-password').SecretValue
```
