# Makefile para facilitar comandos do projeto

.PHONY: help

help: ## Mostra esta ajuda
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-30s\033[0m %s\n", $$1, $$2}'

# =============================================================================
# Setup e Instalação
# =============================================================================

setup: ## Executa setup inicial do projeto
	@chmod +x setup.sh
	@./setup.sh

install: ## Instala dependências do Composer
	@docker-compose exec php composer install

update: ## Atualiza dependências do Composer
	@docker-compose exec php composer update

# =============================================================================
# Docker
# =============================================================================

build: ## Constrói os containers Docker
	@docker-compose build --no-cache

up: ## Inicia os containers
	@docker-compose up -d

down: ## Para e remove os containers
	@docker-compose down

restart: ## Reinicia os containers
	@docker-compose restart

logs: ## Mostra logs de todos os containers
	@docker-compose logs -f

logs-php: ## Mostra logs do PHP
	@docker-compose logs -f php

logs-nginx: ## Mostra logs do Nginx
	@docker-compose logs -f nginx

logs-db: ## Mostra logs do banco de dados
	@docker-compose logs -f database

ps: ## Lista containers em execução
	@docker-compose ps

# =============================================================================
# Acesso aos Containers
# =============================================================================

shell-php: ## Acessa shell do container PHP
	@docker-compose exec php bash

shell-nginx: ## Acessa shell do container Nginx
	@docker-compose exec nginx sh

shell-db: ## Acessa MySQL CLI
	@docker-compose exec database mysql -u$${DB_USER} -p$${DB_PASSWORD} $${DB_NAME}

# =============================================================================
# Symfony
# =============================================================================

console: ## Executa comando Symfony console (use: make console cmd="make:controller")
	@docker-compose exec php php bin/console $(cmd)

cc: ## Limpa cache
	@docker-compose exec php php bin/console cache:clear

warmup: ## Aquece cache
	@docker-compose exec php php bin/console cache:warmup

routes: ## Lista todas as rotas
	@docker-compose exec php php bin/console debug:router

controller: ## Cria novo controller (use: make controller name=Home)
	@docker-compose exec php php bin/console make:controller $(name)Controller

entity: ## Cria nova entity (use: make entity name=User)
	@docker-compose exec php php bin/console make:entity $(name)

# =============================================================================
# Banco de Dados
# =============================================================================

db-create: ## Cria banco de dados
	@docker-compose exec php php bin/console doctrine:database:create --if-not-exists

db-drop: ## Remove banco de dados
	@docker-compose exec php php bin/console doctrine:database:drop --force

db-migrate: ## Executa migrations
	@docker-compose exec php php bin/console doctrine:migrations:migrate --no-interaction

db-migration: ## Cria nova migration
	@docker-compose exec php php bin/console make:migration

db-reset: db-drop db-create db-migrate ## Reseta banco de dados completamente

db-fixtures: ## Carrega fixtures (se instalado)
	@docker-compose exec php php bin/console doctrine:fixtures:load --no-interaction

# =============================================================================
# Backup e Restore
# =============================================================================

backup: ## Cria backup do banco de dados
	@chmod +x scripts/backup.sh
	@./scripts/backup.sh

restore: ## Restaura backup (use: make restore file=backups/arquivo.sql.gz)
	@chmod +x scripts/restore.sh
	@./scripts/restore.sh $(file)

# =============================================================================
# Testes
# =============================================================================

test: ## Executa todos os testes
	@chmod +x scripts/test.sh
	@./scripts/test.sh

test-coverage: ## Executa testes com coverage
	@docker-compose exec php php bin/phpunit --coverage-html var/coverage

# =============================================================================
# Code Quality
# =============================================================================

cs-fix: ## Corrige code style (PHP CS Fixer)
	@docker-compose exec php vendor/bin/php-cs-fixer fix src

phpstan: ## Executa análise estática (PHPStan)
	@docker-compose exec php vendor/bin/phpstan analyse src

lint: ## Verifica sintaxe dos templates Twig
	@docker-compose exec php php bin/console lint:twig templates

# =============================================================================
# Produção
# =============================================================================

prod-install: ## Instala dependências para produção
	@docker-compose exec php composer install --no-dev --optimize-autoloader

prod-cache: ## Limpa e aquece cache para produção
	@docker-compose exec php php bin/console cache:clear --env=prod
	@docker-compose exec php php bin/console cache:warmup --env=prod

prod-assets: ## Compila assets para produção
	@docker-compose exec php npm run build

prod-deploy: prod-install prod-cache prod-assets ## Deploy completo para produção

# =============================================================================
# Limpeza
# =============================================================================

clean: ## Limpa cache e arquivos temporários
	@docker-compose exec php rm -rf var/cache/*
	@docker-compose exec php rm -rf var/log/*

clean-all: down clean ## Para containers e limpa tudo
	@docker system prune -f

# =============================================================================
# Informações
# =============================================================================

info: ## Mostra informações do projeto
	@echo "==================================="
	@echo "Informações do Projeto"
	@echo "==================================="
	@echo "Aplicação: http://localhost:$${NGINX_PORT:-8080}"
	@echo "Adminer: http://localhost:$${ADMINER_PORT:-8081}"
	@echo "MailHog: http://localhost:$${MAILHOG_PORT:-8025}"
	@echo "==================================="
	@docker-compose ps
