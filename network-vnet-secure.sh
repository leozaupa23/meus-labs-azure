#!/bin/bash
# NOME: network-vnet-secure.sh
# DESCRIÇÃO: Cria o Grupo de Recursos, VNet e NSG (Segurança)

# Criando o Grupo de Recursos no Rio
az group create --name RG-Seguranca-RJ --location brazilsouth

# Criando a rede e a sub-rede
az network vnet create \
  --resource-group RG-Seguranca-RJ \
  --name VNet-Principal \
  --address-prefix 10.0.0.0/16 \
  --subnet-name Subnet-Segura \
  --subnet-prefix 10.0.1.0/24

# Criando o NSG (Firewall de Rede)
az network nsg create \
  --resource-group RG-Seguranca-RJ \
  --name NSG-Bloqueio-Total
  
