#!/bin/bash

# Crear un grupo de recursos
az group create -l eastus2 -n GrupoRecursosIaaS

# Crear una máquina virtual
az vm create -n iaas-vm-diego -g GrupoRecursosIaas --image Ubuntu2204 --admin-username diegozuluaga --admin-password Am0_Apr3nd3r$ --size Standard_D2as_v7

# Crear una cuenta de almacenamiento básica
az storage account create -n diegozuluagaiaas -g GrupoRecursosIaaS -l eastus2 --sku Standard_LRS
# El nombre "diegozuluagaiaas" debe ser único. 

# Crear una red virtual
az network vnet create -g GrupoRecursosIaaS -n IaaSVnet004 --address-prefix 10.0.0.0/16 --subnet-name diegoSubnet --subnet-prefixes 10.0.0.0/24

#Eliminar todos los recursos creados
az group delete -n GrupoRecursosIaaS --force-deletion-types Microsoft.Compute/virtualMachines

