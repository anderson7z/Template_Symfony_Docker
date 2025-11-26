# Contribuindo para o Template Symfony + Docker

Primeiramente, obrigado por considerar contribuir para este projeto! 🎉

## Como Contribuir

### Reportando Bugs

Se você encontrou um bug, por favor abra uma issue incluindo:

- Descrição clara do problema
- Passos para reproduzir
- Comportamento esperado vs comportamento atual
- Versões (Docker, Docker Compose, SO)
- Logs relevantes

### Sugerindo Melhorias

Sugestões de melhorias são sempre bem-vindas! Abra uma issue com:

- Descrição clara da melhoria
- Por que essa melhoria seria útil
- Exemplos de uso, se aplicável

### Pull Requests

1. **Fork** o repositório
2. **Clone** seu fork localmente
3. **Crie uma branch** para sua feature:
   ```bash
   git checkout -b feature/minha-feature
   ```
4. **Faça suas alterações**
5. **Teste** suas alterações:
   ```bash
   ./setup.sh
   make test
   ```
6. **Commit** suas mudanças:
   ```bash
   git commit -m "Add: Descrição da mudança"
   ```
7. **Push** para sua branch:
   ```bash
   git push origin feature/minha-feature
   ```
8. Abra um **Pull Request**

### Padrões de Commit

Usamos commits semânticos. Exemplos:

- `Add: Nova funcionalidade`
- `Fix: Correção de bug`
- `Update: Atualização de funcionalidade existente`
- `Docs: Atualização de documentação`
- `Refactor: Refatoração de código`
- `Test: Adição ou modificação de testes`
- `Chore: Tarefas de manutenção`

### Padrões de Código

- Siga as convenções do Symfony
- Use PSR-12 para código PHP
- Documente funções e classes complexas
- Mantenha a documentação atualizada

### Testando

Antes de submeter um PR, certifique-se de:

- [ ] Testar a instalação do zero
- [ ] Verificar se todos os containers iniciam corretamente
- [ ] Testar os scripts de automação
- [ ] Atualizar a documentação se necessário
- [ ] Adicionar testes se aplicável

## Estrutura do Projeto

```
symfony-docker-template/
├── docker/              # Configurações Docker
├── scripts/             # Scripts de automação
├── .env.template        # Template de variáveis
├── docker-compose.yml   # Configuração Docker Compose
├── setup.sh            # Script de instalação
├── Makefile            # Comandos make
└── *.md                # Documentação
```

## Áreas que Precisam de Ajuda

- [ ] Suporte para PostgreSQL
- [ ] Configuração de CI/CD
- [ ] Testes automatizados
- [ ] Melhorias na documentação
- [ ] Tradução para outros idiomas
- [ ] Exemplos de uso

## Código de Conduta

- Seja respeitoso e inclusivo
- Aceite críticas construtivas
- Foque no que é melhor para a comunidade
- Mostre empatia com outros membros

## Dúvidas?

Se tiver dúvidas sobre como contribuir, sinta-se à vontade para:

- Abrir uma issue
- Entrar em contato com os mantenedores
- Consultar a documentação

---

**Obrigado por contribuir! 🚀**
