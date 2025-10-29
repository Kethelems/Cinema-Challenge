# 📚 Documentation Guide - Cinema App

Este diretório contém toda a documentação do projeto Cinema App, incluindo planejamento, execução e relatórios de testes.

## Estrutura do Diretório

```
docs/
├── README.md                        # Este guia
├── doc-Back/                       # Documentação Backend
│   ├── test-plan-backend.md        # Plano estratégico de testes backend
│   ├── test-cases.md               # Casos de teste detalhados API
│   ├── test-execution-report.md    # Relatório de execução API
│   └── test-fixes-report.md        # Relatório de correções
├── doc-Front/                      # Documentação Frontend
│   ├── test-plan-ui.md             # Plano estratégico de testes UI
│   ├── test-scenarios-ui.md        # Cenários de teste UI
│   ├── test-execution-report-ui.md # Relatório de execução UI
│   └── test-corrections-report-ui.md # Relatório de correções UI
├── mind map/                       # Mapas mentais de planejamento
│   ├── Cinema-mental-map(Auth-ApiInfo-Movies).png
│   ├── Cinema-mental-map-(Reservations-Sessions-Setup).png
│   ├── Cinema-mental-map-(Theaters-Users).png
│   ├── fluxo-cliente.md            # Jornada completa do cliente
│   ├── fluxo-administrativo.md     # Fluxo de gestão administrativa
│   ├── rotas-api.md                # Documentação completa das rotas
│   └── README.md                   # Guia dos mapas mentais
├── user-stories/                   # User Stories e critérios de aceitação
│   ├── README.md
│   ├── acceptance-criteria-overview.md
│   ├── authentication-and-profile.md
│   ├── movies-management.md
│   ├── reservations-management.md
│   ├── sessions-management.md
│   └── user-experience.md
├── evidence/                       # Evidências de execução
│   ├── README.md                   # Guia das evidências
│   ├── backend-logs/               # Screenshots dos logs API
│   └── frontend-logs/              # Screenshots dos logs UI
├── innovation-roadmap.md           # Roadmap de inovações propostas
├── genai-prompt-evolution.md       # Evolução dos prompts GenAI
└── SECURITY.md                     # Documentação de segurança
```

Índice de Documentos

### 📋 Documentos de Planejamento

**Backend:**
- **doc-Back/test-plan-backend.md** - Plano estratégico de testes backend
- **doc-Back/test-cases.md** - Casos de teste detalhados API (CT-001 a CT-036)

**Frontend:**
- **doc-Front/test-plan-ui.md** - Plano estratégico de testes UI
- **doc-Front/test-scenarios-ui.md** - Cenários de teste UI

**Geral:**
- **user-stories/** - User Stories organizadas por módulo funcional
- **innovation-roadmap.md** - Propostas de inovação para o projeto
- **genai-prompt-evolution.md** - Evolução dos prompts GenAI
- **SECURITY.md** - Documentação de segurança

### 📊 Relatórios de Execução

**Backend:**
- **doc-Back/test-execution-report.md** - Relatório de execução API
- **doc-Back/test-fixes-report.md** - Relatório de correções

**Frontend:**
- **doc-Front/test-execution-report-ui.md** - Relatório de execução UI
- **doc-Front/test-corrections-report-ui.md** - Relatório de correções UI

### 📸 Evidências de Execução
- **evidence/** - Screenshots e evidências visuais dos testes
- **evidence/backend-logs/** - Logs e relatórios dos testes de API
- **evidence/frontend-logs/** - Logs e screenshots dos testes de UI

### 🧠 Mapas Mentais
Representações visuais dos componentes do sistema e cobertura de testes:

**Mapas Originais (PNG):**
- **Cinema-mental-map(Auth-ApiInfo-Movies).png** - Fluxos de autenticação e gerenciamento de filmes
- **Cinema-mental-map-(Reservations-Sessions-Setup).png** - Sistema de reservas e gerenciamento de sessões
- **Cinema-mental-map-(Theaters-Users).png** - Gerenciamento de teatros e operações de usuários

**Mapas por Fluxo de Usuário (MD):**
- **rotas-api.md** - Documentação completa das rotas da API

## Como Interpretar os Documentos

### Documentos Markdown
- **Casos de Teste**: Cenários de teste manual abrangentes com prioridades, tags e passos detalhados
- **Plano de Testes**: Abordagem técnica, escopo e metodologia de testes
- **Relatório de Execução**: Resumo de resultados, métricas e recomendações
- **User Stories**: Requisitos funcionais e critérios de aceitação
- **Roadmap de Inovações**: Propostas de melhorias e evoluções

### Mapas Mentais
- **Visão Geral**: Compreensão de alto nível do sistema
- **Relacionamentos**: Como diferentes módulos interagem
- **Cobertura de Testes**: Áreas cobertas pelos cenários de teste

## Processo de Atualização da Documentação

### Quando Atualizar:
- Novas funcionalidades adicionadas ao sistema
- Cenários de teste modificados ou expandidos
- Execução de testes concluída
- Requisitos alterados

### Fluxo de Atualização:
1. **Fase de Planejamento**: Atualizar critérios de aceitação e planos de teste
2. **Fase de Execução**: Gerar novos mapas mentais se o escopo mudar
3. **Fase de Conclusão**: Atualizar relatórios de teste com resultados mais recentes
4. **Revisão**: Garantir que todos os documentos reflitam o estado atual do sistema

### Diretrizes de Manutenção:
- Manter documentos sincronizados com mudanças de código
- Atualizar números de versão e datas
- Arquivar versões antigas quando ocorrerem mudanças significativas
- Manter consistência entre documentação técnica e de negócio

## Documentação Relacionada

- [Testes Manuais](../manual-tests/) - Cenários de teste detalhados e coleções Postman
- [Testes Automatizados](../automated-tests/) - Implementação Robot Framework
- [README Principal](../README.md) - Visão geral do projeto

## Estatísticas da Documentação

### Documentação Backend:
- **4 documentos principais** de planejamento e execução API
- **36 Cenários de Teste Manuais** com cobertura completa
- **39 Cenários Automatizados** (Robot Framework)

### Documentação Frontend:
- **4 documentos principais** de planejamento e execução UI
- **10 Cenários Automatizados UI** (Robot Framework)

### Documentação Geral:
- **12 User Stories** distribuídas em 5 módulos funcionais
- **59 Critérios de Aceitação** totalmente mapeados
- **4 Mapas Mentais** (3 PNG originais + 1 MD de rotas)
- **Total: 49 Cenários Automatizados** (39 API + 10 UI)
- **Inovações propostas** para evolução do projeto
