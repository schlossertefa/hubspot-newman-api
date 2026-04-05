# HubSpot Newman API

Projeto de automação de testes de API para o módulo **Contacts** da HubSpot CRM, com foco em qualidade, rastreabilidade e integração contínua.

A ideia é cobrir os principais fluxos da API — criação, leitura, atualização e deleção de contatos — além de cenários de erro, usando Postman como ferramenta de design e Newman como runner no pipeline.

## Stack

- **Postman** — criação das coleções e cenários
- **Newman** + **htmlextra** — execução e relatórios
- **GitHub Actions** — CI/CD
- **n8n** — orquestração e automação do pipeline de testes

## Como rodar

```bash
npm install
cp environments/hubspot_env.postman_environment.json.example environments/hubspot_env.postman_environment.json
# edite o arquivo e adicione seu token HubSpot

npm test          # todos os testes
npm run test:smoke  # apenas smoke
```

> O token nunca é commitado. Em CI, é injetado via secret `HUBSPOT_TOKEN`.
