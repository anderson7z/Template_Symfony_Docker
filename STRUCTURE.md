# 📁 Estrutura do Projeto

```
symfony-docker-template/
│
├── 📄 .dockerignore                    # Arquivos ignorados no build Docker
├── 📄 .env.template                    # Template de variáveis de ambiente
├── 📄 .gitignore                       # Arquivos ignorados pelo Git
├── 📄 CHANGELOG.md                     # Histórico de versões
├── 📄 CONTRIBUTING.md                  # Guia de contribuição
├── 📄 DEPLOY.md                        # Guia de deploy para produção
├── 📄 EXAMPLES.md                      # Exemplos práticos de uso
├── 📄 LICENSE                          # Licença MIT
├── 📄 Makefile                         # Comandos make para facilitar desenvolvimento
├── 📄 QUICKSTART.md                    # Guia de início rápido
├── 📄 README.md                        # Documentação principal (PT-BR)
├── 📄 docker-compose.yml               # Docker Compose para desenvolvimento
├── 📄 docker-compose.prod.yml          # Docker Compose para produção
├── 📄 setup.sh                         # Script de instalação automatizada
│
├── 📁 app/                             # Aplicação Symfony (criada após setup)
│   ├── 📁 bin/                         # Executáveis (console)
│   ├── 📁 config/                      # Configurações do Symfony
│   ├── 📁 migrations/                  # Migrations do banco de dados
│   ├── 📁 public/                      # Arquivos públicos (index.php)
│   ├── 📁 src/                         # Código fonte
│   │   ├── 📁 Controller/              # Controllers
│   │   ├── 📁 Entity/                  # Entities (modelos)
│   │   ├── 📁 Form/                    # Formulários
│   │   ├── 📁 Repository/              # Repositories
│   │   └── 📄 Kernel.php               # Kernel do Symfony
│   ├── 📁 templates/                   # Templates Twig
│   ├── 📁 tests/                       # Testes automatizados
│   ├── 📁 var/                         # Cache e logs
│   │   ├── 📁 cache/                   # Cache do Symfony
│   │   └── 📁 log/                     # Logs
│   ├── 📁 vendor/                      # Dependências do Composer
│   ├── 📄 .env                         # Variáveis de ambiente (não versionado)
│   ├── 📄 .env.local                   # Variáveis locais (não versionado)
│   ├── 📄 composer.json                # Dependências PHP
│   ├── 📄 composer.lock                # Lock de dependências
│   ├── 📄 symfony.lock                 # Lock do Symfony Flex
│   └── 📄 phpunit.xml.dist             # Configuração PHPUnit
│
├── 📁 backups/                         # Backups do banco de dados
│   └── 📄 *.sql.gz                     # Arquivos de backup
│
├── 📁 docker/                          # Configurações Docker
│   │
│   ├── 📁 mysql/                       # Configurações MySQL
│   │   ├── 📁 init/                    # Scripts de inicialização
│   │   │   └── 📄 01-init.sql          # Script inicial do MySQL
│   │   └── 📄 prod.cnf                 # Configuração MySQL produção
│   │
│   ├── 📁 nginx/                       # Configurações Nginx
│   │   ├── 📄 default.conf             # Config Nginx desenvolvimento
│   │   └── 📄 default-prod.conf        # Config Nginx produção
│   │
│   └── 📁 php/                         # Configurações PHP
│       ├── 📄 Dockerfile               # Dockerfile do PHP-FPM
│       ├── 📄 php.ini                  # Config PHP desenvolvimento
│       └── 📄 php-prod.ini             # Config PHP produção
│
└── 📁 scripts/                         # Scripts de automação
    ├── 📄 backup.sh                    # Criar backup do banco
    ├── 📄 composer.sh                  # Helper para Composer
    ├── 📄 restore.sh                   # Restaurar backup
    ├── 📄 symfony.sh                   # Helper para comandos Symfony
    └── 📄 test.sh                      # Executar testes
```

## 📊 Estatísticas do Template

- **Total de Arquivos**: ~30 arquivos
- **Linhas de Código**: ~2000+ linhas
- **Documentação**: ~8 arquivos MD (50+ páginas)
- **Scripts de Automação**: 6 scripts
- **Configurações Docker**: 3 serviços principais + 3 auxiliares

## 🎯 Arquivos Principais

### Configuração

| Arquivo | Descrição |
|---------|-----------|
| `.env.template` | Template com todas as variáveis configuráveis |
| `docker-compose.yml` | Orquestração de containers (desenvolvimento) |
| `docker-compose.prod.yml` | Orquestração de containers (produção) |
| `Makefile` | Comandos facilitadores |

### Docker

| Arquivo | Descrição |
|---------|-----------|
| `docker/php/Dockerfile` | Imagem PHP com extensões Symfony |
| `docker/php/php.ini` | Configurações PHP desenvolvimento |
| `docker/php/php-prod.ini` | Configurações PHP produção |
| `docker/nginx/default.conf` | Nginx desenvolvimento |
| `docker/nginx/default-prod.conf` | Nginx produção com SSL |
| `docker/mysql/prod.cnf` | MySQL otimizado |

### Scripts

| Script | Função |
|--------|--------|
| `setup.sh` | Instalação completa do projeto |
| `scripts/symfony.sh` | Executar comandos Symfony |
| `scripts/composer.sh` | Executar comandos Composer |
| `scripts/backup.sh` | Backup automático do banco |
| `scripts/restore.sh` | Restaurar backup |
| `scripts/test.sh` | Executar testes |

### Documentação

| Arquivo | Conteúdo |
|---------|----------|
| `README.md` | Documentação completa (PT-BR) |
| `QUICKSTART.md` | Guia de início rápido |
| `EXAMPLES.md` | Exemplos práticos de uso |
| `DEPLOY.md` | Guia de deploy para produção |
| `CONTRIBUTING.md` | Como contribuir |
| `CHANGELOG.md` | Histórico de versões |

## 🔧 Serviços Docker

### Desenvolvimento (docker-compose.yml)

1. **PHP-FPM** (porta 9000)
   - PHP 8.2
   - Composer
   - Symfony CLI
   - Xdebug

2. **Nginx** (porta 8080)
   - Servidor web
   - Proxy reverso para PHP

3. **MySQL** (porta 3306)
   - Banco de dados
   - Volume persistente

4. **Redis** (porta 6379)
   - Cache
   - Sessões

5. **MailHog** (porta 8025)
   - Captura de emails
   - Interface web

6. **Adminer** (porta 8081)
   - Gerenciamento de banco
   - Interface web

### Produção (docker-compose.prod.yml)

1. **PHP-FPM**
   - Otimizado para produção
   - Sem Xdebug
   - OPcache habilitado

2. **Nginx**
   - SSL/TLS
   - Compressão Gzip
   - Cache de assets

3. **MySQL**
   - Configurações otimizadas
   - Backup automático

4. **Redis**
   - Cache LRU
   - Limite de memória

## 📈 Fluxo de Trabalho

```
┌─────────────────┐
│  1. Clone/Setup │
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│ 2. Configure    │
│    .env         │
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│ 3. Run setup.sh │
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│ 4. Develop      │
│    - make       │
│    - scripts    │
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│ 5. Test         │
│    - make test  │
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│ 6. Deploy       │
│    - prod.yml   │
└─────────────────┘
```

## 🎨 Tecnologias Incluídas

- **Backend**: PHP 8.2, Symfony 6/7
- **Servidor Web**: Nginx
- **Banco de Dados**: MySQL 8.0
- **Cache**: Redis
- **Containerização**: Docker, Docker Compose
- **Ferramentas**: Composer, Symfony CLI, Make
- **Desenvolvimento**: Xdebug, MailHog, Adminer
- **Testes**: PHPUnit

## 📦 Pacotes Symfony Sugeridos

O template suporta instalação fácil de:

- `symfony/orm-pack` - Doctrine ORM
- `symfony/maker-bundle` - Gerador de código
- `symfony/security-bundle` - Autenticação
- `symfony/mailer` - Envio de emails
- `symfony/form` - Formulários
- `symfony/validator` - Validação
- `symfony/webpack-encore-bundle` - Assets
- `api` - API Platform
- `nelmio/cors-bundle` - CORS
- `lexik/jwt-authentication-bundle` - JWT

## 🚀 Comandos Rápidos

```bash
# Instalação
./setup.sh

# Desenvolvimento
make up
make logs
make shell-php

# Symfony
./scripts/symfony.sh make:controller
./scripts/symfony.sh make:entity

# Banco de Dados
make db-migrate
make backup

# Testes
make test

# Produção
docker-compose -f docker-compose.prod.yml up -d
```

---

**Template criado com ❤️ para a comunidade Symfony**
