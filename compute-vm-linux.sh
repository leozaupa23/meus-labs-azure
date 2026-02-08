#!/bin/bash
# NOME: compute-vm-linux.sh
# DESCRIÇÃO: Cria uma VM Ubuntu econômica e sem IP público (Seguro)

az vm create \
  --resource-group RG-Seguranca-RJ \
  --name VM-Engenheiro-Cloud \
  --image Ubuntu2204 \
  --admin-username engcloud \
  --vnet-name VNet-Principal \
  --subnet Subnet-Segura \
  --public-ip-address "" \
  --nsg NSG-Bloqueio-Total \
  --size Standard_B1s
