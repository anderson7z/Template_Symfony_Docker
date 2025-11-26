#!/bin/bash

# =============================================================================
# Script de Restauração do Banco de Dados
# =============================================================================

set -e

# Load environment variables
export $(cat .env | grep -v '^#' | xargs)

if [ -z "$1" ]; then
    echo "❌ Uso: ./scripts/restore.sh <arquivo_backup.sql.gz>"
    echo ""
    echo "Backups disponíveis:"
    ls -lh backups/
    exit 1
fi

BACKUP_FILE=$1

if [ ! -f "${BACKUP_FILE}" ]; then
    echo "❌ Arquivo não encontrado: ${BACKUP_FILE}"
    exit 1
fi

echo "⚠️  ATENÇÃO: Isso irá substituir todos os dados do banco de dados!"
read -p "Deseja continuar? (s/N): " confirm

if [ "$confirm" != "s" ] && [ "$confirm" != "S" ]; then
    echo "❌ Operação cancelada."
    exit 0
fi

echo "🗄️  Restaurando backup..."

# Decompress if needed
if [[ $BACKUP_FILE == *.gz ]]; then
    gunzip -c ${BACKUP_FILE} | docker-compose exec -T database mysql \
        -u${DB_USER} \
        -p${DB_PASSWORD} \
        ${DB_NAME}
else
    cat ${BACKUP_FILE} | docker-compose exec -T database mysql \
        -u${DB_USER} \
        -p${DB_PASSWORD} \
        ${DB_NAME}
fi

echo "✅ Backup restaurado com sucesso!"
