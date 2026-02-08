#!/bin/bash
# NOME: storage-blob-setup.sh
# DESCRIÇÃO: Cria conta de armazenamento com foco em baixo custo

# O nome da conta precisa ser único, por isso usamos o timestamp $(date +%s)
az storage account create \
  --name "stlab$(date +%s)" \
  --resource-group RG-Seguranca-RJ \
  --location brazilsouth \
  --sku Standard_LRS \
  --kind StorageV2 \
  --access-tier Cool

echo "✅ Armazenamento configurado na camada Cool para economia de custos."
