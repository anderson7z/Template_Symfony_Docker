# Changelog

Todas as mudanças notáveis neste projeto serão documentadas neste arquivo.

O formato é baseado em [Keep a Changelog](https://keepachangelog.com/pt-BR/1.0.0/),
e este projeto adere ao [Semantic Versioning](https://semver.org/lang/pt-BR/).

## [1.0.0] - 2024-11-26

### Adicionado
- Template inicial completo para projetos Symfony com Docker
- Docker Compose com PHP 8.2, Nginx, MySQL 8.0, Redis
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
