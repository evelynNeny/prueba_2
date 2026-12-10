
@description('Nombre de la cuenta de almacenamiento')
param storageAccountName string

@description('Nombre del contenedor privado')
param containerName string = 'documentos'

@description('Días de retención de archivos eliminados')
@minValue(1)
@maxValue(365)
param retentionDays int

@description('Ubicación de los recursos')
param location string = resourceGroup().location

// Cuenta de almacenamiento
resource storageAccount 'Microsoft.Storage/storageAccounts@2023-05-01' = {
  name: storageAccountName
  location: location
  sku: {
    name: 'Standard_LRS'
  }
  kind: 'StorageV2'
  properties: {
    supportsHttpsTrafficOnly: true
    minimumTlsVersion: 'TLS1_2'
    allowBlobPublicAccess: false
  }
}

// Configuración del servicio Blob
resource blobService 'Microsoft.Storage/storageAccounts/blobServices@2023-05-01' = {
  parent: storageAccount
  name: 'default'
  properties: {
    deleteRetentionPolicy: {
      enabled: true
      days: retentionDays
    }
  }
}

// Contenedor privado
resource container 'Microsoft.Storage/storageAccounts/blobServices/containers@2023-05-01' = {
  parent: blobService
  name: containerName
  properties: {
    publicAccess: 'None'
  }
}

// Resultados
output storageAccountId string = storageAccount.id
output containerNameOutput string = container.name
output retentionConfigured int = retentionDays
