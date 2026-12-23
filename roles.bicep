targetScope = 'resourceGroup'

@description('Object ID of the cv-read Entra security group')
param readerGroupId string

var reader = subscriptionResourceId('Microsoft.Authorization/roleDefinitions', 'acdd72a7-3385-48ef-bd42-f606fba81ae7')
resource readAccess 'Microsoft.Authorization/roleAssignments@2022-04-01' = {
  name: guid(resourceGroup().id, readerGroupId, reader)
  properties: {
    principalId: readerGroupId
    principalType: 'Group'
    roleDefinitionId: reader
  }
}