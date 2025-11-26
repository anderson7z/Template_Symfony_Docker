# 🚀 Guia de Início Rápido

Este guia irá te ajudar a começar rapidamente com o template Symfony + Docker.

## ⚡ Instalação em 3 Passos

### 1️⃣ Configure o ambiente

```bash
# Copie o template de variáveis
cp .env.template .env

# Edite o .env e configure seu projeto
nano .env  # ou use seu editor preferido
```

**Variáveis principais para configurar:**
```env
PROJECT_NAME=meu_projeto        # Nome do seu projeto
DB_NAME=meu_banco              # Nome do banco de dados
DB_USER=usuario                # Usuário do banco
DB_PASSWORD=senha_forte        # Senha do banco
```

### 2️⃣ Execute o setup

```bash
# Torne o script executável
chmod +x setup.sh

# Execute o setup
./setup.sh
```

### 3️⃣ Acesse sua aplicação

- **Aplicação**: http://localhost:8080
- **Adminer** (Gerenciar BD): http://localhost:8081
- **MailHog** (Emails): http://localhost:8025

## 📝 Primeiros Passos

### Criar seu primeiro Controller

```bash
# Usando o script helper
./scripts/symfony.sh make:controller HomeController

# Ou usando make
make controller name=Home

# Ou diretamente
docker-compose exec php php bin/console make:controller HomeController
```

### Criar uma Entity

```bash
# Criar entity User
./scripts/symfony.sh make:entity User

# Ou
make entity name=User
```

### Criar e executar Migration

```bash
# Criar migration
./scripts/symfony.sh make:migration

# Executar migration
./scripts/symfony.sh doctrine:migrations:migrate

# Ou usando make
make db-migration
make db-migrate
```

## 🛠️ Comandos Mais Usados

### Com Make (Recomendado)

```bash
make help          # Ver todos os comandos disponíveis
make up            # Iniciar containers
make down          # Parar containers
make logs          # Ver logs
make shell-php     # Acessar container PHP
make cc            # Limpar cache
make db-migrate    # Executar migrations
make test          # Executar testes
```

### Com Scripts

```bash
./scripts/symfony.sh cache:clear              # Limpar cache
./scripts/symfony.sh debug:router             # Ver rotas
./scripts/composer.sh require symfony/mailer  # Instalar pacote
./scripts/backup.sh                           # Backup do BD
```

### Com Docker Compose

```bash
docker-compose up -d                          # Iniciar
docker-compose down                           # Parar
docker-compose logs -f                        # Logs
docker-compose exec php bash                  # Shell PHP
```

## 🎯 Casos de Uso Comuns

### Instalar um novo pacote Symfony

```bash
# Mailer
./scripts/composer.sh require symfony/mailer

# Security
./scripts/composer.sh require symfony/security-bundle

# API Platform
./scripts/composer.sh require api
```

### Criar um CRUD completo

```bash
# 1. Criar entity
./scripts/symfony.sh make:entity Product

# 2. Criar migration
./scripts/symfony.sh make:migration

# 3. Executar migration
./scripts/symfony.sh doctrine:migrations:migrate

# 4. Criar CRUD
./scripts/symfony.sh make:crud Product
```

### Trabalhar com Forms

```bash
# Criar form
./scripts/symfony.sh make:form ProductType

# Criar form baseado em entity
./scripts/symfony.sh make:form ProductType Product
```

### Autenticação

```bash
# Criar User entity
./scripts/symfony.sh make:user

# Criar sistema de login
./scripts/symfony.sh make:auth

# Criar registration form
./scripts/symfony.sh make:registration-form
```

## 🔍 Debugging

### Ver logs em tempo real

```bash
# Todos os logs
make logs

# Apenas PHP
make logs-php

# Apenas Nginx
make logs-nginx

# Logs do Symfony
docker-compose exec php tail -f var/log/dev.log
```

### Verificar rotas

```bash
./scripts/symfony.sh debug:router
```

### Verificar serviços

```bash
./scripts/symfony.sh debug:container
```

### Verificar configuração

```bash
./scripts/symfony.sh debug:config
```

## 📧 Testar Emails

Todos os emails enviados pela aplicação são capturados pelo MailHog:

1. Acesse: http://localhost:8025
2. Envie um email pela aplicação
3. Veja o email no MailHog

## 🗄️ Gerenciar Banco de Dados

### Via Adminer (Interface Web)

1. Acesse: http://localhost:8081
2. Faça login com:
   - **Sistema**: MySQL
   - **Servidor**: database
   - **Usuário**: valor de `DB_USER` no .env
   - **Senha**: valor de `DB_PASSWORD` no .env
   - **Base de dados**: valor de `DB_NAME` no .env

### Via Linha de Comando

```bash
# Acessar MySQL CLI
make shell-db

# Ou
docker-compose exec database mysql -u${DB_USER} -p${DB_PASSWORD} ${DB_NAME}
```

## 💾 Backup e Restore

### Criar Backup

```bash
make backup
# Backup salvo em: backups/meu_projeto_20231120_143000.sql.gz
```

### Restaurar Backup

```bash
make restore file=backups/meu_projeto_20231120_143000.sql.gz
```

## 🚨 Problemas Comuns

### Porta já em uso

Edite `.env` e altere a porta:
```env
NGINX_PORT=8081
```

Reinicie:
```bash
make restart
```

### Erro de permissão

```bash
docker-compose exec php chmod -R 777 var/
```

### Cache não limpa

```bash
make clean
make cc
```

### Container não inicia

```bash
make down
make build
make up
```

## 📚 Próximos Passos

1. ✅ Leia a [documentação completa](README.md)
2. ✅ Configure seu IDE para Xdebug
3. ✅ Instale pacotes adicionais conforme necessário
4. ✅ Configure testes automatizados
5. ✅ Explore a [documentação oficial do Symfony](https://symfony.com/doc)

## 💡 Dicas

- Use `make help` para ver todos os comandos disponíveis
- Mantenha o `.env` atualizado e nunca commite ele no Git
- Faça backups regulares do banco de dados
- Use o MailHog para testar emails em desenvolvimento
- Configure Xdebug para debugging eficiente

---

**Precisa de ajuda?** Consulte a [documentação completa](README.md) ou abra uma issue no repositório.
