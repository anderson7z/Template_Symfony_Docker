# 🚀 Template Symfony + Docker

Template completo e profissional para desenvolvimento de projetos Symfony com Docker. Este template está pronto para uso em produção e desenvolvimento, com todas as configurações necessárias já incluídas.

## 📋 Índice

- [Características](#-características)
- [Pré-requisitos](#-pré-requisitos)
- [Instalação Rápida](#-instalação-rápida)
- [Configuração](#-configuração)
- [Estrutura do Projeto](#-estrutura-do-projeto)
- [Serviços Incluídos](#-serviços-incluídos)
- [Scripts Disponíveis](#-scripts-disponíveis)
- [Comandos Úteis](#-comandos-úteis)
- [Desenvolvimento](#-desenvolvimento)
- [Produção](#-produção)
- [Troubleshooting](#-troubleshooting)
- [Contribuindo](#-contribuindo)

## ✨ Características

- ✅ **Docker Compose** completo com todos os serviços necessários
- ✅ **PHP 8.3** com todas as extensões Symfony
- ✅ **Nginx** otimizado para Symfony
- ✅ **MySQL 8.0** para banco de dados
- ✅ **Redis** para cache e sessões
- ✅ **MailHog** para testes de email em desenvolvimento
- ✅ **Adminer** para gerenciamento do banco de dados
- ✅ **Xdebug** configurado para debugging
- ✅ **Scripts de automação** para tarefas comuns
- ✅ **Configuração via variáveis de ambiente**
- ✅ **Pronto para produção e desenvolvimento**

## 📦 Pré-requisitos

Antes de começar, certifique-se de ter instalado:

- [Docker](https://docs.docker.com/get-docker/) (versão 20.10 ou superior)
- [Docker Compose](https://docs.docker.com/compose/install/) (versão 2.0 ou superior)
- Git (opcional, para clonar o repositório)

### Verificar instalação:

```bash
docker --version
docker-compose --version
```

### 📌 Instalação no WSL (Windows Subsystem for Linux)

Se você está usando WSL, siga estas etapas adicionais:

1. **Certifique-se de que o Docker Desktop está rodando** no Windows com integração WSL2 ativada
   - Abra o Docker Desktop
   - Vá em Settings → Resources → WSL Integration
   - Ative a integração para sua distribuição WSL

2. **Corrija line endings antes de executar:**
   ```bash
   sed -i 's/\r$//' setup.sh .env
   chmod +x setup.sh
   ```

3. **Execute o setup:**
   ```bash
   bash setup.sh
   ```

#### ⚠️ Problemas Comuns no WSL

**Erro: "command not found" ou "$'\r': command not found"**
- **Causa:** Arquivos com line endings CRLF (Windows) em vez de LF (Linux)
- **Solução:**
  ```bash
  sed -i 's/\r$//' setup.sh
  sed -i 's/\r$//' .env
  chmod +x setup.sh
  ```

**Erro: "Docker não está rodando"**
- **Causa:** Docker Desktop não está iniciado ou integração WSL não está ativada
- **Solução:** 
  1. Inicie o Docker Desktop no Windows
  2. Verifique se a integração WSL está ativada nas configurações

**Erro: "Permission denied" ao criar arquivos**
- **Causa:** Problemas de permissão entre Windows e WSL
- **Solução:** Execute os comandos dentro do WSL, não do Windows
  ```bash
  # Certifique-se de estar no WSL
  cd /home/seu_usuario/seu_projeto
  bash setup.sh
  ```

**Erro: "use_savepoints: Unrecognized option"**
- **Causa:** Configuração incompatível do Doctrine
- **Solução:** O script setup.sh agora corrige isso automaticamente. Se ainda ocorrer:
  ```bash
  sed -i '/use_savepoints:/d' app/config/packages/doctrine.yaml
  docker-compose restart php
  ```


## 🚀 Instalação Rápida

### 1. Clone ou baixe este template

```bash
git clone <seu-repositorio> meu-projeto
cd meu-projeto
```

### 2. Configure as variáveis de ambiente

```bash
cp .env.template .env
```

Edite o arquivo `.env` e configure as variáveis conforme seu projeto:

```env
PROJECT_NAME=meu_projeto
DB_NAME=meu_banco
DB_USER=meu_usuario
DB_PASSWORD=senha_segura
# ... outras configurações
```

### 3. Execute o script de setup

```bash
chmod +x setup.sh
./setup.sh
```

O script irá:
- ✅ Criar o projeto Symfony
- ✅ Construir os containers Docker
- ✅ Instalar todas as dependências
- ✅ Configurar o banco de dados
- ✅ Configurar permissões

### 4. Acesse sua aplicação

Após a instalação, acesse:

- **Aplicação**: http://localhost:8080
- **Adminer**: http://localhost:8081
- **MailHog**: http://localhost:8025

## ⚙️ Configuração

### Arquivo .env

O arquivo `.env` contém todas as configurações do projeto. Principais variáveis:

#### Configurações do Projeto

```env
PROJECT_NAME=my_symfony_app    # Nome do projeto (usado em containers e volumes)
APP_ENV=dev                     # Ambiente (dev, prod, test)
APP_DEBUG=1                     # Debug mode (1 = ativo, 0 = inativo)
APP_SECRET=change_this_secret   # Secret key do Symfony
```

#### Configurações do Banco de Dados

```env
DB_ENGINE=mysql                 # Engine do banco (mysql, postgresql)
DB_VERSION=8.0                  # Versão do banco
DB_HOST=database                # Host do banco
DB_PORT=3306                    # Porta do banco
DB_NAME=symfony_db              # Nome do banco
DB_USER=symfony_user            # Usuário do banco
DB_PASSWORD=symfony_password    # Senha do banco
```

#### Configurações do PHP

```env
PHP_VERSION=8.3                 # Versão do PHP
PHP_MEMORY_LIMIT=512M           # Limite de memória
PHP_UPLOAD_MAX_FILESIZE=20M     # Tamanho máximo de upload
```

#### Configurações do Nginx

```env
NGINX_PORT=8080                 # Porta do Nginx
SERVER_NAME=localhost           # Nome do servidor
```

#### Configurações do Redis

```env
REDIS_HOST=redis                # Host do Redis
REDIS_PORT=6379                 # Porta do Redis
REDIS_PASSWORD=redis_password   # Senha do Redis
```

## 📁 Estrutura do Projeto

```
symfony-docker-template/
├── app/                        # Aplicação Symfony
│   ├── bin/
│   ├── config/
│   ├── public/
│   ├── src/
│   ├── templates/
│   ├── var/
│   └── vendor/
├── docker/                     # Configurações Docker
│   ├── nginx/
│   │   └── default.conf       # Configuração Nginx
│   ├── php/
│   │   ├── Dockerfile         # Dockerfile PHP
│   │   └── php.ini            # Configurações PHP
│   └── mysql/
│       └── init/              # Scripts de inicialização do MySQL
├── scripts/                    # Scripts de automação
│   ├── symfony.sh             # Helper para comandos Symfony
│   ├── composer.sh            # Helper para Composer
│   ├── backup.sh              # Backup do banco de dados
│   ├── restore.sh             # Restaurar backup
│   └── test.sh                # Executar testes
├── backups/                    # Backups do banco de dados
├── .env.template              # Template de variáveis de ambiente
├── .env                       # Variáveis de ambiente (não versionado)
├── .gitignore                 # Arquivos ignorados pelo Git
├── docker-compose.yml         # Configuração Docker Compose
├── setup.sh                   # Script de instalação
└── README.md                  # Esta documentação
```

## 🐳 Serviços Incluídos

### PHP-FPM (Container: `{PROJECT_NAME}_php`)

- PHP 8.3 com todas as extensões necessárias
- Composer instalado
- Symfony CLI instalado
- Xdebug configurado
- Extensões: PDO, MySQL, Redis, GD, Intl, Zip, etc.

### Nginx (Container: `{PROJECT_NAME}_nginx`)

- Servidor web otimizado para Symfony
- Compressão Gzip habilitada
- Cache de assets configurado
- Porta: 8080 (configurável)

### MySQL (Container: `{PROJECT_NAME}_db`)

- MySQL 8.0
- Porta: 3306
- Volume persistente para dados
- Scripts de inicialização suportados

### Redis (Container: `{PROJECT_NAME}_redis`)

- Cache e sessões
- Porta: 6379
- Senha configurável

### MailHog (Container: `{PROJECT_NAME}_mailhog`)

- Captura de emails em desenvolvimento
- Interface web: http://localhost:8025
- SMTP: localhost:1025

### Adminer (Container: `{PROJECT_NAME}_adminer`)

- Gerenciamento de banco de dados
- Interface web: http://localhost:8081
- Suporta MySQL, PostgreSQL, SQLite, etc.

## 🛠️ Scripts Disponíveis

Todos os scripts estão no diretório `scripts/` e devem ser executados a partir da raiz do projeto.

### symfony.sh

Executa comandos Symfony dentro do container PHP:

```bash
./scripts/symfony.sh make:controller HomeController
./scripts/symfony.sh doctrine:migrations:migrate
./scripts/symfony.sh cache:clear
```

### composer.sh

Executa comandos Composer dentro do container PHP:

```bash
./scripts/composer.sh require symfony/mailer
./scripts/composer.sh update
./scripts/composer.sh install
```

### backup.sh

Cria backup do banco de dados:

```bash
./scripts/backup.sh
```

O backup será salvo em `backups/` com timestamp.

### restore.sh

Restaura backup do banco de dados:

```bash
./scripts/restore.sh backups/meu_projeto_20231120_143000.sql.gz
```

### test.sh

Executa testes PHPUnit:

```bash
./scripts/test.sh
./scripts/test.sh --filter=MeuTest
```

## 📝 Comandos Úteis

### Gerenciamento de Containers

```bash
# Iniciar containers
docker-compose up -d

# Parar containers
docker-compose stop

# Parar e remover containers
docker-compose down

# Reiniciar containers
docker-compose restart

# Ver logs
docker-compose logs -f

# Ver logs de um serviço específico
docker-compose logs -f php
docker-compose logs -f nginx

# Ver status dos containers
docker-compose ps
```

### Acessar Containers

```bash
# Acessar container PHP
docker-compose exec php bash

# Acessar container MySQL
docker-compose exec database mysql -u${DB_USER} -p${DB_PASSWORD}

# Acessar container Nginx
docker-compose exec nginx sh
```

### Comandos Symfony

```bash
# Criar controller
docker-compose exec php php bin/console make:controller

# Criar entity
docker-compose exec php php bin/console make:entity

# Criar migration
docker-compose exec php php bin/console make:migration

# Executar migrations
docker-compose exec php php bin/console doctrine:migrations:migrate

# Limpar cache
docker-compose exec php php bin/console cache:clear

# Listar rotas
docker-compose exec php php bin/console debug:router

# Criar usuário (se usando security)
docker-compose exec php php bin/console make:user
```

### Comandos Composer

```bash
# Instalar dependências
docker-compose exec php composer install

# Atualizar dependências
docker-compose exec php composer update

# Adicionar pacote
docker-compose exec php composer require nome/pacote

# Remover pacote
docker-compose exec php composer remove nome/pacote
```

### Banco de Dados

```bash
# Criar banco de dados
docker-compose exec php php bin/console doctrine:database:create

# Dropar banco de dados
docker-compose exec php php bin/console doctrine:database:drop --force

# Executar migrations
docker-compose exec php php bin/console doctrine:migrations:migrate

# Reverter migration
docker-compose exec php php bin/console doctrine:migrations:migrate prev

# Gerar migration
docker-compose exec php php bin/console make:migration

# Executar SQL direto
docker-compose exec database mysql -u${DB_USER} -p${DB_PASSWORD} ${DB_NAME} -e "SELECT * FROM users;"
```

## 💻 Desenvolvimento

### Configuração para Desenvolvimento

1. **Habilitar Xdebug**:

Edite o arquivo `.env`:

```env
XDEBUG_MODE=debug
```

Reinicie o container PHP:

```bash
docker-compose restart php
```

2. **Configurar IDE** (PHPStorm):

- Host: `localhost`
- Port: `9003`
- IDE Key: `PHPSTORM`
- Path mappings: `/var/www/html` → `./app`

3. **Hot Reload com Webpack Encore**:

```bash
# Instalar Webpack Encore
docker-compose exec php composer require symfony/webpack-encore-bundle

# Instalar dependências Node
docker-compose exec php npm install

# Modo watch
docker-compose exec php npm run watch
```

### Debugging

```bash
# Ver logs do PHP
docker-compose logs -f php

# Ver logs do Nginx
docker-compose logs -f nginx

# Ver logs de erro do Symfony
docker-compose exec php tail -f var/log/dev.log

# Verificar configuração do PHP
docker-compose exec php php -i

# Verificar extensões instaladas
docker-compose exec php php -m
```

## 🚀 Produção

### Preparação para Produção

1. **Atualizar .env**:

```env
APP_ENV=prod
APP_DEBUG=0
XDEBUG_MODE=off
```

2. **Otimizar autoloader**:

```bash
docker-compose exec php composer install --no-dev --optimize-autoloader
```

3. **Limpar e aquecer cache**:

```bash
docker-compose exec php php bin/console cache:clear --env=prod
docker-compose exec php php bin/console cache:warmup --env=prod
```

4. **Compilar assets**:

```bash
docker-compose exec php npm run build
```

5. **Configurar permissões**:

```bash
docker-compose exec php chmod -R 755 var/
```

### Deploy

Para deploy em produção, considere:

- Usar volumes nomeados para dados persistentes
- Configurar backup automático
- Usar secrets do Docker para senhas
- Configurar SSL/TLS (Let's Encrypt)
- Usar proxy reverso (Traefik, Nginx Proxy Manager)
- Configurar monitoramento (Prometheus, Grafana)

## 🔧 Troubleshooting

> 📖 **Para um guia completo de solução de problemas, consulte [TROUBLESHOOTING.md](TROUBLESHOOTING.md)**

Aqui estão algumas soluções rápidas para problemas comuns:


### Container não inicia

```bash
# Ver logs detalhados
docker-compose logs

# Reconstruir containers
docker-compose down
docker-compose build --no-cache
docker-compose up -d
```

### Erro de permissão

```bash
# Corrigir permissões do diretório var/
docker-compose exec php chown -R symfony:symfony var/
docker-compose exec php chmod -R 777 var/
```

### Banco de dados não conecta

```bash
# Verificar se o container está rodando
docker-compose ps

# Verificar logs do MySQL
docker-compose logs database

# Testar conexão
docker-compose exec php php bin/console doctrine:query:sql "SELECT 1"
```

### Cache não limpa

```bash
# Limpar cache manualmente
docker-compose exec php rm -rf var/cache/*
docker-compose exec php php bin/console cache:clear
```

### Porta já em uso

Edite o arquivo `.env` e altere as portas:

```env
NGINX_PORT=8081
ADMINER_PORT=8082
MAILHOG_PORT=8026
```

Reinicie os containers:

```bash
docker-compose down
docker-compose up -d
```

## 📚 Recursos Adicionais

- [Documentação Symfony](https://symfony.com/doc/current/index.html)
- [Documentação Docker](https://docs.docker.com/)
- [Documentação Docker Compose](https://docs.docker.com/compose/)
- [Symfony Best Practices](https://symfony.com/doc/current/best_practices.html)

## 🤝 Contribuindo

Contribuições são bem-vindas! Sinta-se à vontade para:

1. Fazer fork do projeto
2. Criar uma branch para sua feature (`git checkout -b feature/MinhaFeature`)
3. Commit suas mudanças (`git commit -m 'Add: Minha nova feature'`)
4. Push para a branch (`git push origin feature/MinhaFeature`)
5. Abrir um Pull Request

## 📄 Licença

Este projeto está sob a licença MIT. Veja o arquivo `LICENSE` para mais detalhes.

## 👨‍💻 Autor

Desenvolvido com ❤️ para a comunidade Symfony

---

**⭐ Se este template foi útil, considere dar uma estrela no repositório!**
