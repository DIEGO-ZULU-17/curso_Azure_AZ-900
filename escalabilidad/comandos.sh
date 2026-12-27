#!/bin/bash

# Crear un grupo de recursos
az group create -l eastus2 -n GrupoRecursosEscalables

# Crear un plan de servicio
az appservice plan create -g GrupoRecursosEscalables -n aminWebEscalable
### CORREGIDO
az appservice plan create -g GrupoRecursosEscalables -n DiegoWebEscalable --sku S1 -l westus3

# Crear una aplicación web
az webapp create -g GrupoRecursosEscalables -p aminWebEscalable -n aminespinozaweb
### CORREGIDO
az webapp create -g GrupoRecursosEscalables -p DiegoWebEscalable -n diegozuluagaweb --runtime "PYTHON:3.15"

# Eliminar todos los recursos creados
az group delete -n GrupoRecursosEscalables