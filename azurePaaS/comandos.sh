#!/bin/bash

# Crear un grupo de recursos
az group create -l eastus2 -n GrupoRecursosPaaS

# Crear una base de datos de Cosmos DB
az provider register --namespace Microsoft.DocumentDB
az provider show -n Microsoft.DocumentDB
az cosmosdb create --name cosmospaas123 --resource-group GrupoRecursosPaaS

# Desplegar un servidor de SQL
az provider register --namespace Microsoft.Sql
az provider show -n Microsoft.Sql
az sql server create -l eastus2 -g GrupoRecursosPaaS -n serverPaasDiego001 -u diegozuluaga -p Am0_Apr3nd3r$
## Si sale el error: (RegionDoesNotAllowProvisioning) Location 'West US 2' is not accepting creation of new Windows Azure SQL Database servers at this time.
## Debes reemplazar eastus2 en el parámetro -l por una región alternativa menos saturada, y cambiar el nombre en -n por uno nuevo.   
az sql server create -l westus3 -g GrupoRecursosPaaS -n serverPaasDiego004 -u diegozuluaga -p Am0_Apr3nd3r$

### Si quieres ver la lista de regiones disponibles en tu cuenta, ejecuta:
az account list-locations --query "[].{Nombre:name, Region:displayName}" -o table
### Puedes revisar qué regiones permiten SQL Server con tu cuenta verificando políticas asignadas con: 
az policy assignment list -o table 

# Crear una web app (junto con un plan de servicio)
## Asegúrate de que quede en estado Registered:
az provider register --namespace Microsoft.Web
az provider show -n Microsoft.Web --query "registrationState" -o tsv
## Prueba:
az appservice plan create -g GrupoRecursosPaaS -n DiegoWebPlan
## Si sale error: Crea el plan especificando --sku F1 (Free, $0) o --sku B1 (Basic). Si tu región por defecto (eastus2) te da restricción de cuota, agrega -l con la misma región que te funcionó para SQL (por ejemplo, -l westus2):
az appservice plan create -g GrupoRecursosPaaS -n DiegoWebPlan --sku F1 -l westus3

# Crear aplicación web

###Consulta los runtimes soportados en tu versión de Azure CLI
### Ejecuta el siguiente comando para ver la lista exacta de valores válidos:
az webapp list-runtimes --os-type linux
### Vuelve a ejecutar el comando añadiendo --runtime con uno de los valores de la lista anterior (por ejemplo, "PYTHON:3.15"):
az webapp create -g GrupoRecursosPaaS -p DiegoWebPlan -n diegozuluagaweb --runtime "PYTHON:3.15"

#Eliminar todos los recursos creados
az group delete -n GrupoRecursosPaaS