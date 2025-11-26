# 🚀 Guia de Deploy para Produção

Este guia fornece instruções detalhadas para fazer deploy da sua aplicação Symfony em produção.

## 📋 Pré-requisitos

- Servidor com Docker e Docker Compose instalados
- Acesso SSH ao servidor
- Domínio configurado (opcional, mas recomendado)
- Certificado SSL (Let's Encrypt recomendado)

## 🔧 Preparação

### 1. Configurar Variáveis de Ambiente

Copie o `.env.template` para `.env` e configure para produção:

```env
# Ambiente
APP_ENV=prod
APP_DEBUG=0
APP_SECRET=GERE_UMA_CHAVE_SECRETA_FORTE_AQUI

# Banco de Dados - Use senhas fortes!
DB_ROOT_PASSWORD=senha_root_muito_forte
DB_PASSWORD=senha_usuario_muito_forte

# Redis
REDIS_PASSWORD=senha_redis_muito_forte

# Portas
NGINX_PORT=80  # ou 443 para SSL

# Email - Configure seu servidor SMTP real
MAILER_DSN=smtp://usuario:senha@smtp.seuservidor.com:587
```

### 2. Gerar APP_SECRET

```bash
# Gerar uma chave secreta forte
openssl rand -hex 32
```

### 3. Otimizar Aplicação

```bash
# Instalar dependências de produção
docker-compose exec php composer install --no-dev --optimize-autoloader

# Limpar e aquecer cache
docker-compose exec php php bin/console cache:clear --env=prod
docker-compose exec php php bin/console cache:warmup --env=prod

# Compilar assets (se usar Webpack Encore)
docker-compose exec php npm run build
```

## 🐳 Deploy com Docker Compose

### Opção 1: Deploy Simples

```bash
# 1. Clonar repositório no servidor
git clone seu-repositorio.git /var/www/meu-projeto
cd /var/www/meu-projeto

# 2. Configurar .env
cp .env.template .env
nano .env  # Configure as variáveis

# 3. Iniciar com docker-compose de produção
docker-compose -f docker-compose.prod.yml up -d

# 4. Executar migrations
docker-compose exec php php bin/console doctrine:migrations:migrate --no-interaction

# 5. Criar usuário admin (se necessário)
docker-compose exec php php bin/console app:create-admin
```

### Opção 2: Deploy com Script Automatizado

Crie um script `deploy.sh`:

```bash
#!/bin/bash

set -e

echo "🚀 Iniciando deploy..."

# Pull latest changes
git pull origin main

# Build containers
docker-compose -f docker-compose.prod.yml build --no-cache

# Stop old containers
docker-compose -f docker-compose.prod.yml down

# Start new containers
docker-compose -f docker-compose.prod.yml up -d

# Wait for database
sleep 10

# Install dependencies
docker-compose exec -T php composer install --no-dev --optimize-autoloader

# Run migrations
docker-compose exec -T php php bin/console doctrine:migrations:migrate --no-interaction

# Clear cache
docker-compose exec -T php php bin/console cache:clear --env=prod
docker-compose exec -T php php bin/console cache:warmup --env=prod

# Set permissions
docker-compose exec -T php chown -R symfony:symfony var/
docker-compose exec -T php chmod -R 755 var/

echo "✅ Deploy concluído!"
```

Tornar executável e usar:

```bash
chmod +x deploy.sh
./deploy.sh
```

## 🔒 Configurar SSL com Let's Encrypt

### Usando Certbot

```bash
# 1. Instalar Certbot
sudo apt-get update
sudo apt-get install certbot

# 2. Obter certificado
sudo certbot certonly --standalone -d seudominio.com -d www.seudominio.com

# 3. Configurar Nginx para usar SSL
# Edite docker/nginx/default-prod.conf
```

Configuração Nginx com SSL:

```nginx
server {
    listen 80;
    server_name seudominio.com www.seudominio.com;
    return 301 https://$server_name$request_uri;
}

server {
    listen 443 ssl http2;
    server_name seudominio.com www.seudominio.com;
    
    ssl_certificate /etc/letsencrypt/live/seudominio.com/fullchain.pem;
    ssl_certificate_key /etc/letsencrypt/live/seudominio.com/privkey.pem;
    
    ssl_protocols TLSv1.2 TLSv1.3;
    ssl_ciphers HIGH:!aNULL:!MD5;
    ssl_prefer_server_ciphers on;
    
    # ... resto da configuração
}
```

Atualizar docker-compose.prod.yml:

```yaml
nginx:
  volumes:
    - /etc/letsencrypt:/etc/letsencrypt:ro
  ports:
    - "80:80"
    - "443:443"
```

### Renovação Automática

```bash
# Adicionar ao crontab
sudo crontab -e

# Adicionar linha:
0 3 * * * certbot renew --quiet && docker-compose -f /var/www/meu-projeto/docker-compose.prod.yml restart nginx
```

## 📊 Monitoramento

### Logs

```bash
# Ver todos os logs
docker-compose -f docker-compose.prod.yml logs -f

# Logs específicos
docker-compose -f docker-compose.prod.yml logs -f php
docker-compose -f docker-compose.prod.yml logs -f nginx

# Logs do Symfony
docker-compose exec php tail -f var/log/prod.log
```

### Health Checks

Adicione endpoints de health check:

```php
// src/Controller/HealthController.php
#[Route('/health', name: 'health_check')]
public function check(): Response
{
    return new Response('healthy', 200);
}
```

### Monitoramento com Prometheus (Opcional)

Adicione ao docker-compose.prod.yml:

```yaml
prometheus:
  image: prom/prometheus
  volumes:
    - ./prometheus.yml:/etc/prometheus/prometheus.yml
  ports:
    - "9090:9090"

grafana:
  image: grafana/grafana
  ports:
    - "3000:3000"
```

## 💾 Backup Automatizado

### Script de Backup Diário

```bash
#!/bin/bash
# /var/www/meu-projeto/backup-daily.sh

cd /var/www/meu-projeto
./scripts/backup.sh

# Manter apenas últimos 7 dias
find backups/ -name "*.sql.gz" -mtime +7 -delete

# Upload para S3 (opcional)
# aws s3 cp backups/ s3://meu-bucket/backups/ --recursive
```

### Cron para Backup

```bash
sudo crontab -e

# Backup diário às 2h da manhã
0 2 * * * /var/www/meu-projeto/backup-daily.sh
```

## 🔄 Estratégias de Deploy

### Blue-Green Deployment

```bash
# Terminal 1 - Green (atual)
docker-compose -f docker-compose.prod.yml -p green up -d

# Terminal 2 - Blue (novo)
docker-compose -f docker-compose.prod.yml -p blue up -d

# Testar blue
# Se OK, trocar no load balancer

# Remover green
docker-compose -f docker-compose.prod.yml -p green down
```

### Rolling Update

```bash
# Atualizar um serviço por vez
docker-compose -f docker-compose.prod.yml up -d --no-deps --build php
docker-compose -f docker-compose.prod.yml up -d --no-deps --build nginx
```

## 🛡️ Segurança

### Checklist de Segurança

- [ ] APP_DEBUG=0 em produção
- [ ] Senhas fortes em todas as variáveis
- [ ] SSL/TLS configurado
- [ ] Firewall configurado (UFW, iptables)
- [ ] Apenas portas necessárias expostas
- [ ] Backups automatizados
- [ ] Logs de acesso configurados
- [ ] Rate limiting configurado
- [ ] CORS configurado corretamente
- [ ] Headers de segurança configurados

### Configurar Firewall

```bash
# UFW
sudo ufw allow 22/tcp   # SSH
sudo ufw allow 80/tcp   # HTTP
sudo ufw allow 443/tcp  # HTTPS
sudo ufw enable
```

### Rate Limiting no Nginx

```nginx
# No default-prod.conf
http {
    limit_req_zone $binary_remote_addr zone=one:10m rate=10r/s;
    
    server {
        location / {
            limit_req zone=one burst=20;
        }
    }
}
```

## 📈 Performance

### Otimizações

1. **OPcache**: Já configurado em `php-prod.ini`
2. **Redis**: Configurado para cache e sessões
3. **Nginx**: Gzip e cache de assets
4. **MySQL**: Configurações otimizadas em `prod.cnf`

### CDN (Opcional)

Configure um CDN (CloudFlare, AWS CloudFront) para assets estáticos.

## 🔍 Troubleshooting

### Container não inicia

```bash
docker-compose -f docker-compose.prod.yml logs
docker-compose -f docker-compose.prod.yml ps
```

### Erro 500

```bash
# Ver logs do Symfony
docker-compose exec php tail -f var/log/prod.log

# Ver logs do PHP
docker-compose exec php tail -f /var/log/php_errors.log
```

### Banco de dados não conecta

```bash
# Verificar se container está rodando
docker-compose ps database

# Testar conexão
docker-compose exec php php bin/console doctrine:query:sql "SELECT 1"
```

## 📚 Recursos Adicionais

- [Symfony Deployment Best Practices](https://symfony.com/doc/current/deployment.html)
- [Docker Production Best Practices](https://docs.docker.com/develop/dev-best-practices/)
- [Nginx Performance Tuning](https://www.nginx.com/blog/tuning-nginx/)

---

**Boa sorte com seu deploy! 🚀**
