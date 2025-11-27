# Changelog

Todas as mudanças notáveis neste projeto serão documentadas neste arquivo.

O formato é baseado em [Keep a Changelog](https://keepachangelog.com/pt-BR/1.0.0/),
e este projeto adere ao [Semantic Versioning](https://semver.org/lang/pt-BR/).

## [1.1.0] - 2025-11-26

### Corrigido
- 🐛 **PHP Version Incompatibility**: Atualizado de PHP 8.2 para PHP 8.3 para compatibilidade com Doctrine Bundle 3.0+ e PHPUnit 12+
- 🐛 **Doctrine Configuration**: Removido automaticamente `use_savepoints` inválido do arquivo de configuração do Doctrine
- 🐛 **Line Endings (CRLF/LF)**: Adicionado `.gitattributes` para forçar LF em arquivos shell e configuração
- 🐛 **Setup Script Permissions**: Corrigido problema de permissões ao criar projeto Symfony (instalação direta em `app/` sem diretório temporário)
- 🐛 **Docker Validation**: Adicionada verificação se Docker está rodando antes de executar comandos
- 🐛 **WSL Detection**: Adicionada detecção automática de WSL e correção de line endings

### Adicionado
- 📝 Seção completa de instalação para WSL no README
- 📝 Documentação de problemas comuns no WSL e suas soluções
- 📝 Arquivo de exemplo de configuração Doctrine (`doctrine.yaml.example`)
- ✅ Validação automática de ambiente (Docker rodando, WSL, etc)
- ✅ Correção automática de line endings em WSL

### Melhorado
- 📚 Documentação atualizada com todas as referências de PHP 8.3
- 🔧 Script `setup.sh` mais robusto com melhor tratamento de erros
- 🔧 Mensagens de erro mais claras e informativas


## [1.0.0] - 2024-11-26

### Adicionado
- Template inicial completo para projetos Symfony com Docker
- Docker Compose com PHP 8.3, Nginx, MySQL 8.0, Redis
- MailHog para testes de email em desenvolvimento
- Adminer para gerenciamento de banco de dados
- Scripts de automação (setup, backup, restore, test)
- Makefile com comandos úteis
- Configuração completa via variáveis de ambiente (.env)
- Xdebug configurado para debugging
- Documentação completa em português
- Guia de início rápido
- Suporte para múltiplas versões do Symfony
- Otimizações para produção
- Scripts helper para Symfony e Composer

### Características
- ✅ Pronto para desenvolvimento e produção
- ✅ Totalmente configurável via .env
- ✅ Backup e restore automatizados
- ✅ Testes configurados
- ✅ Cache com Redis
- ✅ Logs centralizados
- ✅ Documentação completa

## [Unreleased]

### Planejado
- [ ] Suporte para PostgreSQL
- [ ] Configuração de CI/CD
- [ ] Docker Swarm / Kubernetes configs
- [ ] Monitoramento com Prometheus
- [ ] Elasticsearch para logs
- [ ] Traefik para proxy reverso
- [ ] Certificados SSL automáticos
