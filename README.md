# CRM API Test Automation — HubSpot

Automação de testes de API para o módulo **Contacts** da HubSpot CRM API.

## Stack
- **Postman** — criação e execução das requests
- **Newman** — runner via terminal e CI/CD
- **Node.js** — ambiente de execução
- **GitHub Actions** — integração contínua

## Estrutura

```
crm-api-test-automation-hubspot/
├── collections/
│   └── CRM_Contacts.postman_collection.json
├── environments/
│   └── hubspot_env.postman_environment.json.example  ← template (sem token)
├── docs/
│   ├── fluxograma/
│   │   └── fluxo.md
│   ├── bugs/
│   └── evidencias/
│       └── contacts/
├── scripts/
│   └── run-tests.sh
├── .gitignore
├── package.json
└── README.md
```

## Configuração

### 1. Instalar dependências
```bash
npm install
```

### 2. Configurar ambiente
```bash
cp environments/hubspot_env.postman_environment.json.example environments/hubspot_env.postman_environment.json
```
Edite o arquivo e substitua `pat-na1-SEU-TOKEN-AQUI` pelo seu Private App Token do HubSpot.

### 3. Criar Private App no HubSpot
1. Acesse: Settings → Integrations → Private Apps
2. Crie um novo app
3. Adicione os escopos:
   - `crm.objects.contacts.read`
   - `crm.objects.contacts.write`
4. Gere o token e cole no arquivo de ambiente

## Execução

### Via npm
```bash
# Todos os testes
npm test

# Apenas smoke
npm run test:smoke
```

### Via script
```bash
bash scripts/run-tests.sh
```

## CTs — Módulo Contacts

| CT | Descrição | Método | Status |
|---|---|---|---|
| CT-CONTACT-001 | Criar contato válido | POST | 201 |
| CT-CONTACT-002 | Listar contatos | GET | 200 |
| CT-CONTACT-003 | Buscar contato por ID | GET | 200 |
| CT-CONTACT-004 | Atualizar contato | PATCH | 200 |
| CT-CONTACT-005 | Email duplicado | POST | 409 |
| CT-CONTACT-006 | Campo inválido | POST | 400 |
| CT-CONTACT-007 | Contato inexistente | GET | 404 |
| CT-CONTACT-008 | Token inválido | GET | 401 |
| CT-CONTACT-009 | Deletar contato | DELETE | 204 |

## Fluxo Smoke

Criar → Buscar → Atualizar → Deletar

Ver diagrama completo: [docs/fluxograma/fluxo.md](docs/fluxograma/fluxo.md)

## CI/CD — GitHub Actions

Os testes rodam automaticamente em cada push para `main` ou `develop`.

### Configurar o secret no GitHub
1. No repositório → **Settings** → **Secrets and variables** → **Actions**
2. Clique em **New repository secret**
3. Nome: `HUBSPOT_TOKEN`
4. Valor: seu token `pat-na1-...`
5. Clique em **Add secret**

O workflow `.github/workflows/api-tests.yml` monta o arquivo de ambiente em runtime usando o secret — o token nunca fica exposto no repositório.

### Relatório de execução
Após cada run, o relatório HTML fica disponível na aba **Actions** → execução → **Artifacts** por 30 dias.

### Badge de status (adicionar ao topo do README após criar o repositório)
```markdown
![API Tests](https://github.com/SEU_USUARIO/crm-api-test-automation-hubspot/actions/workflows/api-tests.yml/badge.svg)
```
