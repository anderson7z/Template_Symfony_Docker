# ⚡ Referência Rápida - Comandos Essenciais

## 🚀 Instalação

```bash
# 1. Configurar
cp .env.template .env && nano .env

# 2. Instalar
./setup.sh

# 3. Verificar
docker-compose ps
```

## 🐳 Docker

```bash
# Iniciar
docker-compose up -d
make up

# Parar
docker-compose down
make down

# Reiniciar
docker-compose restart
make restart

# Logs
docker-compose logs -f
make logs

# Status
docker-compose ps
make ps

# Reconstruir
docker-compose build --no-cache
make build
```

## 🔧 Symfony Console

```bash
# Via script (recomendado)
./scripts/symfony.sh [comando]

# Via make
make console cmd="[comando]"

# Direto
docker-compose exec php php bin/console [comando]

# Exemplos
./scripts/symfony.sh make:controller HomeController
./scripts/symfony.sh make:entity Product
./scripts/symfony.sh cache:clear
./scripts/symfony.sh debug:router
```

## 📦 Composer

```bash
# Via script (recomendado)
./scripts/composer.sh [comando]

# Direto
docker-compose exec php composer [comando]

# Exemplos
./scripts/composer.sh require symfony/mailer
./scripts/composer.sh update
./scripts/composer.sh install
```

## 🗄️ Banco de Dados

```bash
# Criar banco
make db-create
./scripts/symfony.sh doctrine:database:create

# Criar migration
make db-migration
./scripts/symfony.sh make:migration

# Executar migrations
make db-migrate
./scripts/symfony.sh doctrine:migrations:migrate

# Resetar banco (CUIDADO!)
make db-reset

# Backup
make backup
./scripts/backup.sh

# Restore
make restore file=backups/arquivo.sql.gz
./scripts/restore.sh backups/arquivo.sql.gz
```

## 🛠️ Generators (Make)

```bash
# Controller
./scripts/symfony.sh make:controller NomeController
make controller name=Nome

# Entity
./scripts/symfony.sh make:entity NomeEntity
make entity name=Nome

# CRUD
./scripts/symfony.sh make:crud NomeEntity

# Form
./scripts/symfony.sh make:form NomeFormType

# User
./scripts/symfony.sh make:user

# Auth
./scripts/symfony.sh make:auth

# Registration
./scripts/symfony.sh make:registration-form

# Command
./scripts/symfony.sh make:command app:nome-comando

# Test
./scripts/symfony.sh make:test
```

## 🧪 Testes

```bash
# Executar todos
make test
./scripts/test.sh

# Executar específico
./scripts/test.sh --filter=NomeTest

# Com coverage
docker-compose exec php php bin/phpunit --coverage-html var/coverage
```

## 🔍 Debug

```bash
# Ver rotas
./scripts/symfony.sh debug:router
make routes

# Ver serviços
./scripts/symfony.sh debug:container

# Ver configuração
./scripts/symfony.sh debug:config

# Limpar cache
./scripts/symfony.sh cache:clear
make cc

# Logs em tempo real
make logs
make logs-php
make logs-nginx
make logs-db
```

## 🐚 Acessar Containers

```bash
# PHP
docker-compose exec php bash
make shell-php

# Nginx
docker-compose exec nginx sh
make shell-nginx

# MySQL
docker-compose exec database mysql -u${DB_USER} -p${DB_PASSWORD}
make shell-db

# Redis
docker-compose exec redis redis-cli -a ${REDIS_PASSWORD}
```

## 📊 Informações

```bash
# URLs dos serviços
make info

# Aplicação:  http://localhost:8080
# Adminer:    http://localhost:8081
# MailHog:    http://localhost:8025

# Versões
docker --version
docker-compose --version
./scripts/symfony.sh --version
./scripts/composer.sh --version
```

## 🔄 Workflow Comum

```bash
# 1. Criar Entity
./scripts/symfony.sh make:entity Product

# 2. Criar Migration
./scripts/symfony.sh make:migration

# 3. Executar Migration
./scripts/symfony.sh doctrine:migrations:migrate

# 4. Criar Controller/CRUD
./scripts/symfony.sh make:crud Product

# 5. Testar
# http://localhost:8080/product

# 6. Limpar cache
make cc
```

## 🚀 Deploy Produção

```bash
# 1. Configurar .env para produção
APP_ENV=prod
APP_DEBUG=0

# 2. Iniciar com docker-compose de produção
docker-compose -f docker-compose.prod.yml up -d

# 3. Otimizar
docker-compose exec php composer install --no-dev --optimize-autoloader
docker-compose exec php php bin/console cache:clear --env=prod
docker-compose exec php php bin/console cache:warmup --env=prod

# 4. Executar migrations
docker-compose exec php php bin/console doctrine:migrations:migrate --no-interaction
```

## 💾 Backup e Restore

```bash
# Backup manual
make backup

# Backup automático (cron)
0 2 * * * /caminho/para/projeto/scripts/backup.sh

# Restore
make restore file=backups/projeto_20231120_120000.sql.gz

# Listar backups
ls -lh backups/
```

## 🔧 Manutenção

```bash
# Limpar cache
make clean

# Limpar tudo (containers + cache)
make clean-all

# Atualizar dependências
./scripts/composer.sh update

# Ver espaço usado
docker system df

# Limpar Docker
docker system prune -f
```

## 📝 Variáveis .env Importantes

```env
# Projeto
PROJECT_NAME=meu_projeto

# Ambiente
APP_ENV=dev                    # dev, prod, test
APP_DEBUG=1                    # 1 = on, 0 = off

# Banco
DB_NAME=symfony_db
DB_USER=symfony_user
DB_PASSWORD=senha_forte

# Portas
NGINX_PORT=8080
ADMINER_PORT=8081
MAILHOG_PORT=8025

# PHP
PHP_VERSION=8.2
PHP_MEMORY_LIMIT=512M

# Xdebug
XDEBUG_MODE=debug              # debug, off
```

## 🆘 Troubleshooting Rápido

```bash
# Container não inicia
docker-compose logs
docker-compose down && docker-compose up -d

# Erro de permissão
docker-compose exec php chmod -R 777 var/

# Cache não limpa
make clean
docker-compose exec php rm -rf var/cache/*

# Porta em uso
# Alterar NGINX_PORT no .env
docker-compose down && docker-compose up -d

# Reconstruir tudo
docker-compose down
docker-compose build --no-cache
docker-compose up -d
```

## 📚 Documentação

```bash
README.md          # Documentação completa
QUICKSTART.md      # Início rápido
EXAMPLES.md        # Exemplos de código
DEPLOY.md          # Deploy produção
STRUCTURE.md       # Estrutura do projeto
CHECKLIST.md       # Checklist de instalação
OVERVIEW.md        # Visão geral
```

## ⌨️ Atalhos Make

```bash
make help          # Ver todos os comandos
make up            # docker-compose up -d
make down          # docker-compose down
make restart       # docker-compose restart
make logs          # docker-compose logs -f
make shell-php     # Acessar container PHP
make cc            # Limpar cache
make db-migrate    # Executar migrations
make backup        # Criar backup
make test          # Executar testes
make info          # Informações do projeto
```

---

**💡 Dica**: Use `make help` para ver todos os comandos disponíveis!

**📖 Documentação completa**: [README.md](README.md)
