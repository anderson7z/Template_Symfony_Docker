#!/bin/bash

# =============================================================================
# Script de Backup do Banco de Dados
# =============================================================================

set -e

# Load environment variables
export $(cat .env | grep -v '^#' | xargs)

# Create backup directory if it doesn't exist
mkdir -p backups

# Generate backup filename with timestamp
BACKUP_FILE="backups/${PROJECT_NAME}_$(date +%Y%m%d_%H%M%S).sql"

echo "🗄️  Criando backup do banco de dados..."

# Create backup
docker-compose exec -T database mysqldump \
    -u${DB_USER} \
    -p${DB_PASSWORD} \
    ${DB_NAME} > ${BACKUP_FILE}

echo "✓ Backup criado: ${BACKUP_FILE}"

# Compress backup
gzip ${BACKUP_FILE}

echo "✓ Backup comprimido: ${BACKUP_FILE}.gz"
echo "✅ Backup concluído com sucesso!"
