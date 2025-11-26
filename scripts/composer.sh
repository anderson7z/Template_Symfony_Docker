#!/bin/bash

# =============================================================================
# Script Helper para Composer
# =============================================================================

# Executa comandos Composer dentro do container PHP
docker-compose exec php composer "$@"
