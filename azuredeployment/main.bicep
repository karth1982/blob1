param storageName string
param   environmentName string = 'dev'

@secure()
param adminPassword string = 'PLACEHOLDER-NOT-A-REAL-PASSWORD'

resource sa 'Microsoft.Storage/storageAccounts@2023-05-01' = {
  name: storageName
  location: 'westeurope'
  sku: {
    name: 'Standard_GRS'
  }
  kind: 'StorageV2'
  properties: {
    publicNetworkAccess: 'Enabled'
    minimumTlsVersion: 'TLS1_2'
  }
}

output storageId string = sa.id
