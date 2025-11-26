# ✅ Checklist de Instalação e Uso

Use este checklist para garantir que tudo está configurado corretamente.

## 📋 Pré-Instalação

- [ ] Docker instalado e funcionando
  ```bash
  docker --version
  # Deve mostrar: Docker version 20.10.x ou superior
  ```

- [ ] Docker Compose instalado
  ```bash
  docker-compose --version
  # Deve mostrar: Docker Compose version 2.x ou superior
  ```

- [ ] Portas disponíveis (8080, 8081, 8025, 3306, 6379)
  ```bash
  # Linux/Mac
  netstat -tuln | grep -E '8080|8081|8025|3306|6379'
  # Não deve retornar nada (portas livres)
  ```

## 🚀 Instalação

- [ ] Clonar/Baixar o template
  ```bash
  git clone <repositorio> meu-projeto
  cd meu-projeto
  ```

- [ ] Copiar arquivo de ambiente
  ```bash
  cp .env.template .env
  ```

- [ ] Configurar variáveis no .env
  - [ ] `PROJECT_NAME` definido
  - [ ] `DB_NAME` definido
  - [ ] `DB_USER` definido
  - [ ] `DB_PASSWORD` definido (senha forte!)
  - [ ] `DB_ROOT_PASSWORD` definido (senha forte!)
  - [ ] `REDIS_PASSWORD` definido
  - [ ] Portas configuradas (se necessário)

- [ ] Executar setup
  ```bash
  chmod +x setup.sh
  ./setup.sh
  ```

- [ ] Aguardar instalação completa
  - [ ] Containers construídos
  - [ ] Symfony instalado
  - [ ] Dependências instaladas
  - [ ] Banco de dados criado

## ✅ Verificação Pós-Instalação

- [ ] Containers rodando
  ```bash
  docker-compose ps
  # Todos devem estar "Up"
  ```

- [ ] Aplicação acessível
  - [ ] http://localhost:8080 → Página inicial do Symfony
  - [ ] http://localhost:8081 → Adminer
  - [ ] http://localhost:8025 → MailHog

- [ ] Banco de dados conectado
  ```bash
  ./scripts/symfony.sh doctrine:query:sql "SELECT 1"
  # Deve retornar: 1
  ```

- [ ] Cache funcionando
  ```bash
  docker-compose exec redis redis-cli -a ${REDIS_PASSWORD} ping
  # Deve retornar: PONG
  ```

## 🛠️ Primeiro Uso

- [ ] Criar primeiro controller
  ```bash
  ./scripts/symfony.sh make:controller HomeController
  ```

- [ ] Acessar rota criada
  - [ ] http://localhost:8080/home

- [ ] Criar primeira entity
  ```bash
  ./scripts/symfony.sh make:entity Product
  ```

- [ ] Criar e executar migration
  ```bash
  ./scripts/symfony.sh make:migration
  ./scripts/symfony.sh doctrine:migrations:migrate
  ```

- [ ] Verificar tabela criada no Adminer
  - [ ] Acessar http://localhost:8081
  - [ ] Login com credenciais do .env
  - [ ] Verificar tabela `product`

## 🧪 Testes

- [ ] Comandos make funcionando
  ```bash
  make help
  make up
  make logs
  ```

- [ ] Scripts funcionando
  ```bash
  ./scripts/symfony.sh --version
  ./scripts/composer.sh --version
  ```

- [ ] Backup funcionando
  ```bash
  ./scripts/backup.sh
  # Verificar arquivo em backups/
  ```

- [ ] Logs acessíveis
  ```bash
  make logs-php
  make logs-nginx
  ```

## 📧 Teste de Email

- [ ] Enviar email de teste
  ```bash
  ./scripts/symfony.sh make:controller EmailTestController
  ```

- [ ] Adicionar código de envio de email

- [ ] Acessar rota e enviar email

- [ ] Verificar email no MailHog
  - [ ] http://localhost:8025

## 🔐 Segurança (Produção)

- [ ] `APP_ENV=prod` no .env
- [ ] `APP_DEBUG=0` no .env
- [ ] `APP_SECRET` alterado (senha forte)
- [ ] Senhas do banco alteradas
- [ ] `XDEBUG_MODE=off` no .env
- [ ] SSL configurado (se aplicável)
- [ ] Firewall configurado
- [ ] Backup automático configurado

## 📚 Documentação Lida

- [ ] README.md - Documentação principal
- [ ] QUICKSTART.md - Início rápido
- [ ] EXAMPLES.md - Exemplos de uso
- [ ] STRUCTURE.md - Estrutura do projeto
- [ ] DEPLOY.md - Deploy em produção (se aplicável)

## 🎯 Próximos Passos

- [ ] Configurar IDE (PHPStorm, VSCode)
- [ ] Configurar Xdebug
- [ ] Instalar pacotes adicionais necessários
- [ ] Criar estrutura de entities
- [ ] Configurar autenticação (se necessário)
- [ ] Configurar testes automatizados
- [ ] Configurar CI/CD (se aplicável)

## 🐛 Troubleshooting

Se algo não funcionar, verifique:

- [ ] Logs dos containers
  ```bash
  docker-compose logs
  ```

- [ ] Permissões do diretório var/
  ```bash
  docker-compose exec php chmod -R 777 var/
  ```

- [ ] Containers rodando
  ```bash
  docker-compose ps
  ```

- [ ] Portas não estão em uso
  ```bash
  # Alterar portas no .env se necessário
  ```

- [ ] Reconstruir containers
  ```bash
  docker-compose down
  docker-compose build --no-cache
  docker-compose up -d
  ```

## 📞 Suporte

Se precisar de ajuda:

- [ ] Consultar documentação completa (README.md)
- [ ] Verificar EXAMPLES.md para casos de uso
- [ ] Verificar issues no repositório
- [ ] Abrir nova issue com:
  - Descrição do problema
  - Passos para reproduzir
  - Logs relevantes
  - Versões (Docker, SO, etc)

---

## 🎉 Checklist Completo!

Se todos os itens acima estão marcados, parabéns! 🎊

Seu ambiente está pronto para desenvolvimento!

**Comandos úteis para o dia a dia:**

```bash
# Iniciar
make up

# Ver logs
make logs

# Acessar PHP
make shell-php

# Limpar cache
make cc

# Criar controller
./scripts/symfony.sh make:controller NomeController

# Criar entity
./scripts/symfony.sh make:entity NomeEntity

# Migration
make db-migration
make db-migrate

# Backup
make backup

# Testes
make test
```

**Bom desenvolvimento! 🚀**
