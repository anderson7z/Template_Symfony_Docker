#!/bin/bash

# =============================================================================
# Script de Testes
# =============================================================================

set -e

echo "🧪 Executando testes..."

# Install PHPUnit if not installed
if [ ! -f "app/vendor/bin/phpunit" ]; then
    echo "📦 Instalando PHPUnit..."
    docker-compose exec php composer require --dev phpunit/phpunit symfony/test-pack
fi

# Run tests
docker-compose exec php php bin/phpunit "$@"

echo "✅ Testes concluídos!"
