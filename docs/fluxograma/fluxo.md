# Fluxograma — CRM Contacts (HubSpot API)

## Fluxo Smoke Test

```mermaid
flowchart TD
    A([Início]) --> B[CT-CONTACT-001\nCriar contato válido\nPOST /contacts]
    B --> C{Status 201?}
    C -- Sim --> D[Salva contactId\nno environment]
    C -- Não --> E([FALHA])
    D --> F[CT-CONTACT-003\nBuscar por ID\nGET /contacts/:id]
    F --> G{Status 200?}
    G -- Sim --> H[CT-CONTACT-004\nAtualizar contato\nPATCH /contacts/:id]
    G -- Não --> E
    H --> I{Status 200?}
    I -- Sim --> J[CT-CONTACT-009\nDeletar contato\nDELETE /contacts/:id]
    I -- Não --> E
    J --> K{Status 204?}
    K -- Sim --> L([SUCESSO])
    K -- Não --> E
```

## Fluxo Completo (todos os CTs)

```mermaid
flowchart LR
    subgraph SMOKE ["🟢 Smoke Flow"]
        CT001[CT-001\nCriar contato]
        CT002[CT-002\nListar contatos]
        CT003[CT-003\nBuscar por ID]
        CT004[CT-004\nAtualizar]
        CT009[CT-009\nDeletar]
    end

    subgraph ERRORS ["🔴 Error Handling"]
        CT005[CT-005\nEmail duplicado\n409]
        CT006[CT-006\nCampo inválido\n400]
        CT007[CT-007\nID inexistente\n404]
        CT008[CT-008\nToken inválido\n401]
    end

    CT001 --> CT002
    CT001 --> CT003
    CT003 --> CT004
    CT004 --> CT009

    CT001 --> CT005
    CT001 --> CT006
    CT001 --> CT007
    CT001 --> CT008
```

## Mapeamento de CTs

| CT | Método | Endpoint | Status Esperado | Tag |
|---|---|---|---|---|
| CT-CONTACT-001 | POST | /crm/v3/objects/contacts | 201 | @smoke |
| CT-CONTACT-002 | GET | /crm/v3/objects/contacts | 200 | @smoke |
| CT-CONTACT-003 | GET | /crm/v3/objects/contacts/:id | 200 | @smoke |
| CT-CONTACT-004 | PATCH | /crm/v3/objects/contacts/:id | 200 | @smoke |
| CT-CONTACT-005 | POST | /crm/v3/objects/contacts | 409 | @regression |
| CT-CONTACT-006 | POST | /crm/v3/objects/contacts | 400 | @regression |
| CT-CONTACT-007 | GET | /crm/v3/objects/contacts/:id | 404 | @regression |
| CT-CONTACT-008 | GET | /crm/v3/objects/contacts | 401 | @regression |
| CT-CONTACT-009 | DELETE | /crm/v3/objects/contacts/:id | 204 | @smoke |
