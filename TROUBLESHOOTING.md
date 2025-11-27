# 🔧 Guia de Troubleshooting - Template Symfony + Docker

Este documento contém soluções para problemas comuns encontrados durante a instalação e uso do template.

## 📋 Índice

- [Problemas de Instalação](#problemas-de-instalação)
- [Problemas com WSL](#problemas-com-wsl)
- [Problemas com Docker](#problemas-com-docker)
- [Problemas com Symfony](#problemas-com-symfony)
- [Problemas com Banco de Dados](#problemas-com-banco-de-dados)

---

## Problemas de Instalação

### ❌ Erro: "PHP Fatal error: Incompatible versions"

**Sintoma:**
```
Fatal error: Declaration of ... must be compatible with ...
```

**Causa:** Incompatibilidade entre versão do PHP e pacotes instalados.

**Solução:**
1. Verifique se está usando PHP 8.3:
   ```bash
   docker-compose exec php php -v
   ```

2. Se estiver usando versão antiga, atualize o `.env`:
   ```env
   PHP_VERSION=8.3
   ```

3. Reconstrua os containers:
   ```bash
   docker-compose down
   docker-compose build --no-cache
   docker-compose up -d
   ```

---

### ❌ Erro: "Unrecognized option 'use_savepoints'"

**Sintoma:**
```
Unrecognized option 'use_savepoints' under 'doctrine.dbal'
```

**Causa:** Configuração incompatível do Doctrine DBAL.

**Solução Automática:**
O script `setup.sh` agora corrige isso automaticamente. Se o erro persistir:

```bash
# Remover linha problemática
sed -i '/use_savepoints:/d' app/config/packages/doctrine.yaml

# Reiniciar PHP
docker-compose restart php
```

**Solução Manual:**
Edite `app/config/packages/doctrine.yaml` e remova a linha:
```yaml
use_savepoints: true  # ← REMOVER ESTA LINHA
```

---

## Problemas com WSL

### ❌ Erro: "command not found" ou "$'\r': command not found"

**Sintoma:**
```bash
bash: ./setup.sh: /bin/bash^M: bad interpreter: No such file or directory
```
ou
```bash
$'\r': command not found
```

**Causa:** Arquivos com line endings CRLF (Windows) em vez de LF (Linux).

**Solução:**
```bash
# Converter line endings
sed -i 's/\r$//' setup.sh
sed -i 's/\r$//' .env
sed -i 's/\r$//' scripts/*.sh

# Dar permissão de execução
chmod +x setup.sh
chmod +x scripts/*.sh

# Executar novamente
bash setup.sh
```

**Prevenção:**
O arquivo `.gitattributes` já está configurado para prevenir este problema em futuros clones.

---

### ❌ Erro: "Docker não está rodando"

**Sintoma:**
```
Docker não está rodando! Por favor, inicie o Docker Desktop.
```

**Causa:** Docker Desktop não está iniciado ou integração WSL não está ativada.

**Solução:**
1. **Inicie o Docker Desktop** no Windows
2. **Ative a integração WSL:**
   - Abra Docker Desktop
   - Vá em **Settings** → **Resources** → **WSL Integration**
   - Ative a integração para sua distribuição WSL (Ubuntu, Debian, etc.)
   - Clique em **Apply & Restart**

3. **Verifique se está funcionando:**
   ```bash
   docker ps
   ```

---

### ❌ Erro: "Permission denied" ao criar arquivos

**Sintoma:**
```
mv: cannot move 'temp_symfony/*' to 'app/': Permission denied
```

**Causa:** Problemas de permissão entre Windows e WSL, ou uso de diretório temporário.

**Solução:**
A versão 1.1.0+ do template já corrige isso instalando diretamente no diretório `app/`.

Se ainda ocorrer:
```bash
# Limpar diretórios
rm -rf app/*
rm -rf temp_symfony

# Executar setup novamente
bash setup.sh
```

**Importante:** Execute sempre os comandos **dentro do WSL**, não do PowerShell/CMD do Windows.

---

## Problemas com Docker

### ❌ Container não inicia

**Sintoma:**
```
ERROR: Container ... exited with code 1
```

**Solução:**
```bash
# Ver logs detalhados
docker-compose logs

# Logs de um serviço específico
docker-compose logs php
docker-compose logs nginx
docker-compose logs database

# Reconstruir containers
docker-compose down
docker-compose build --no-cache
docker-compose up -d
```

---

### ❌ Porta já em uso

**Sintoma:**
```
Error: bind: address already in use
```

**Solução:**
Edite o arquivo `.env` e altere as portas:

```env
NGINX_PORT=8081      # Era 8080
ADMINER_PORT=8082    # Era 8081
MAILHOG_PORT=8026    # Era 8025
```

Reinicie os containers:
```bash
docker-compose down
docker-compose up -d
```

---

### ❌ Erro de memória/recursos

**Sintoma:**
```
Container killed due to memory limit
```

**Solução:**
1. Aumente o limite de memória do Docker Desktop:
   - Settings → Resources → Memory
   - Recomendado: mínimo 4GB

2. Ajuste o limite de memória do PHP no `.env`:
   ```env
   PHP_MEMORY_LIMIT=1024M
   ```

---

## Problemas com Symfony

### ❌ Erro 500 - Internal Server Error

**Solução:**
```bash
# Ver logs do Symfony
docker-compose exec php tail -f var/log/dev.log

# Limpar cache
docker-compose exec php php bin/console cache:clear

# Verificar permissões
docker-compose exec php chown -R symfony:symfony var/
docker-compose exec php chmod -R 775 var/
```

---

### ❌ Cache não limpa

**Solução:**
```bash
# Limpar cache manualmente
docker-compose exec php rm -rf var/cache/*
docker-compose exec php php bin/console cache:clear

# Se persistir, reiniciar PHP
docker-compose restart php
```

---

### ❌ Rotas não funcionam (404)

**Solução:**
```bash
# Verificar rotas disponíveis
docker-compose exec php php bin/console debug:router

# Limpar cache de rotas
docker-compose exec php php bin/console cache:clear

# Verificar configuração do Nginx
docker-compose exec nginx cat /etc/nginx/conf.d/default.conf
```

---

## Problemas com Banco de Dados

### ❌ Banco de dados não conecta

**Sintoma:**
```
SQLSTATE[HY000] [2002] Connection refused
```

**Solução:**
```bash
# Verificar se container está rodando
docker-compose ps

# Ver logs do MySQL
docker-compose logs database

# Aguardar banco estar pronto (pode levar 30-60s)
sleep 30

# Testar conexão
docker-compose exec php php bin/console doctrine:query:sql "SELECT 1"
```

---

### ❌ Erro ao criar banco de dados

**Sintoma:**
```
Database already exists
```

**Solução:**
```bash
# Dropar e recriar
docker-compose exec php php bin/console doctrine:database:drop --force
docker-compose exec php php bin/console doctrine:database:create
```

---

### ❌ Migrations não executam

**Solução:**
```bash
# Ver status das migrations
docker-compose exec php php bin/console doctrine:migrations:status

# Executar migrations pendentes
docker-compose exec php php bin/console doctrine:migrations:migrate --no-interaction

# Se houver erro, reverter última migration
docker-compose exec php php bin/console doctrine:migrations:migrate prev
```

---

## 🆘 Solução Drástica - Reset Completo

Se nada funcionar, faça um reset completo:

```bash
# Parar e remover tudo
docker-compose down -v

# Remover diretório da aplicação
rm -rf app/*

# Limpar cache do Docker
docker system prune -a

# Executar setup novamente
bash setup.sh
```

---

## 📞 Ainda com Problemas?

Se nenhuma solução acima funcionou:

1. **Verifique os logs:**
   ```bash
   docker-compose logs > logs.txt
   ```

2. **Verifique versões:**
   ```bash
   docker --version
   docker-compose --version
   php --version  # Dentro do container
   ```

3. **Crie uma issue** no repositório com:
   - Descrição do problema
   - Mensagens de erro completas
   - Saída dos comandos acima
   - Sistema operacional e versão

---

## 📚 Recursos Úteis

- [Documentação Symfony](https://symfony.com/doc/current/index.html)
- [Documentação Docker](https://docs.docker.com/)
- [WSL Documentation](https://docs.microsoft.com/windows/wsl/)
- [Doctrine Documentation](https://www.doctrine-project.org/)

---

**Última atualização:** 2025-11-26 (v1.1.0)
