#!/bin/bash
# run-tests.sh — executa a collection com Newman

COLLECTION="collections/CRM_Contacts.postman_collection.json"
ENVIRONMENT="environments/hubspot_env.postman_environment.json"
REPORTS_DIR="reports"

# Cria pasta de relatórios se não existir
mkdir -p $REPORTS_DIR

echo "=================================="
echo "  CRM API Automation - HubSpot"
echo "=================================="

# Verifica se o arquivo de ambiente existe
if [ ! -f "$ENVIRONMENT" ]; then
  echo ""
  echo "ERRO: Arquivo de ambiente não encontrado!"
  echo "Copie o template e configure seu token:"
  echo "  cp environments/hubspot_env.postman_environment.json.example $ENVIRONMENT"
  echo ""
  exit 1
fi

# Executa todos os testes
echo ""
echo "Executando: Todos os testes..."
newman run $COLLECTION \
  --environment $ENVIRONMENT \
  --reporters cli,htmlextra \
  --reporter-htmlextra-export $REPORTS_DIR/report-full.html

echo ""
echo "Relatório gerado em: $REPORTS_DIR/report-full.html"
