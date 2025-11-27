#!/bin/bash

# =============================================================================
# Script de Inicialização do Projeto Symfony com Docker
# =============================================================================

set -e

# Cores para output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Funções de output
print_success() {
    echo -e "${GREEN}✓ $1${NC}"
}

print_error() {
    echo -e "${RED}✗ $1${NC}"
}

print_info() {
    echo -e "${BLUE}ℹ $1${NC}"
}

print_warning() {
    echo -e "${YELLOW}⚠ $1${NC}"
}

print_header() {
    echo -e "\n${BLUE}========================================${NC}"
    echo -e "${BLUE}$1${NC}"
    echo -e "${BLUE}========================================${NC}\n"
}

# Verificar se o arquivo .env existe
if [ ! -f .env ]; then
    print_warning "Arquivo .env não encontrado!"
    print_info "Copiando .env.template para .env..."
    cp .env.template .env
    print_success "Arquivo .env criado!"
    print_warning "Por favor, edite o arquivo .env com suas configurações antes de continuar."
    print_info "Execute este script novamente após configurar o .env"
    exit 0
fi

# Carregar variáveis do .env
source .env

print_header "Iniciando Setup do Projeto: ${PROJECT_NAME}"

# Verificar se Docker está instalado
if ! command -v docker &> /dev/null; then
    print_error "Docker não está instalado!"
    exit 1
fi

if ! command -v docker-compose &> /dev/null; then
    print_error "Docker Compose não está instalado!"
    exit 1
fi

print_success "Docker e Docker Compose encontrados!"

# Verificar se Docker está rodando
if ! docker ps >/dev/null 2>&1; then
    print_error "Docker não está rodando! Por favor, inicie o Docker Desktop."
    exit 1
fi

print_success "Docker está rodando!"

# Verificar se está no WSL e corrigir line endings
if grep -qi microsoft /proc/version 2>/dev/null; then
    print_warning "WSL detectado! Corrigindo line endings..."
    sed -i 's/\r$//' .env 2>/dev/null || true
    sed -i 's/\r$//' setup.sh 2>/dev/null || true
    print_success "Line endings corrigidos!"
fi

# Criar diretório da aplicação se não existir
if [ ! -d "app" ]; then
    print_info "Criando diretório da aplicação..."
    mkdir -p app
    print_success "Diretório criado!"
fi

# Verificar se Symfony já está instalado
if [ ! -f "app/composer.json" ]; then
    print_header "Instalando Symfony"
    
    print_info "Qual versão do Symfony deseja instalar?"
    echo "1) Symfony 6.x (LTS - Recomendado)"
    echo "2) Symfony 7.x (Latest)"
    echo "3) Versão específica"
    read -p "Escolha uma opção (1-3): " symfony_choice
    
    case $symfony_choice in
        1)
            SYMFONY_VERSION="6.*"
            ;;
        2)
            SYMFONY_VERSION="7.*"
            ;;
        3)
            read -p "Digite a versão (ex: 6.4): " SYMFONY_VERSION
            ;;
        *)
            print_error "Opção inválida!"
            exit 1
            ;;
    esac
    
    print_info "Escolha o tipo de projeto:"
    echo "1) Web Application (Full Stack)"
    echo "2) API/Microservice"
    echo "3) Skeleton (Mínimo)"
    read -p "Escolha uma opção (1-3): " project_type
    
    case $project_type in
        1)
            PROJECT_TYPE="webapp"
            ;;
        2)
            PROJECT_TYPE="api"
            ;;
        3)
            PROJECT_TYPE="skeleton"
            ;;
        *)
            print_error "Opção inválida!"
            exit 1
            ;;
    esac
    
    print_info "Instalando Symfony ${SYMFONY_VERSION} (${PROJECT_TYPE})..."
    
    # Criar projeto Symfony diretamente no diretório app
    docker run --rm -v $(pwd)/app:/app -w /app composer create-project symfony/skeleton:"${SYMFONY_VERSION}" .
    
    # Instalar pacotes adicionais baseado no tipo
    if [ "$PROJECT_TYPE" = "webapp" ]; then
        print_info "Instalando pacotes para Web Application..."
        docker run --rm -v $(pwd)/app:/app -w /app composer require \
            webapp \
            symfony/webpack-encore-bundle \
            symfony/mailer \
            symfony/form \
            symfony/validator \
            symfony/security-bundle
    elif [ "$PROJECT_TYPE" = "api" ]; then
        print_info "Instalando pacotes para API..."
        docker run --rm -v $(pwd)/app:/app -w /app composer require \
            api \
            nelmio/cors-bundle \
            lexik/jwt-authentication-bundle
    fi
    
    # Corrigir configuração do Doctrine (remover use_savepoints se existir)
    print_info "Corrigindo configuração do Doctrine..."
    if [ -f "app/config/packages/doctrine.yaml" ]; then
        sed -i '/use_savepoints:/d' app/config/packages/doctrine.yaml 2>/dev/null || true
        print_success "Configuração do Doctrine corrigida!"
    fi
    
    print_success "Symfony instalado com sucesso!"
else
    print_info "Symfony já está instalado!"
fi

# Build dos containers
print_header "Construindo Containers Docker"
docker-compose build --no-cache
print_success "Containers construídos!"

# Iniciar containers
print_header "Iniciando Containers"
docker-compose up -d
print_success "Containers iniciados!"

# Aguardar banco de dados estar pronto
print_info "Aguardando banco de dados estar pronto..."
sleep 10

# Instalar dependências
print_header "Instalando Dependências"
docker-compose exec -T php composer install
print_success "Dependências instaladas!"

# Criar banco de dados
print_header "Configurando Banco de Dados"
docker-compose exec -T php php bin/console doctrine:database:create --if-not-exists
print_success "Banco de dados criado!"

# Executar migrations se existirem
if [ -d "app/migrations" ] && [ "$(ls -A app/migrations)" ]; then
    print_info "Executando migrations..."
    docker-compose exec -T php php bin/console doctrine:migrations:migrate --no-interaction
    print_success "Migrations executadas!"
fi

# Configurar permissões
print_header "Configurando Permissões"
docker-compose exec -T php chown -R symfony:symfony /var/www/html/var
docker-compose exec -T php chmod -R 775 /var/www/html/var
print_success "Permissões configuradas!"

# Limpar cache
print_info "Limpando cache..."
docker-compose exec -T php php bin/console cache:clear
print_success "Cache limpo!"

# Informações finais
print_header "Setup Concluído com Sucesso!"
print_success "Projeto ${PROJECT_NAME} está pronto!"
echo ""
print_info "Serviços disponíveis:"
echo "  • Aplicação: http://localhost:${NGINX_PORT}"
echo "  • Adminer (DB): http://localhost:${ADMINER_PORT}"
echo "  • MailHog: http://localhost:${MAILHOG_PORT}"
echo ""
print_info "Comandos úteis:"
echo "  • Ver logs: docker-compose logs -f"
echo "  • Parar containers: docker-compose stop"
echo "  • Reiniciar: docker-compose restart"
echo "  • Acessar PHP: docker-compose exec php bash"
echo "  • Executar comandos Symfony: docker-compose exec php php bin/console"
echo ""
print_success "Bom desenvolvimento! 🚀"
