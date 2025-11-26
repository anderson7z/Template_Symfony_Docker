#!/bin/bash

# =============================================================================
# Script Helper para Comandos Symfony
# =============================================================================

# Executa comandos Symfony dentro do container PHP
docker-compose exec php php bin/console "$@"
