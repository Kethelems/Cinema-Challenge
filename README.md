# 🎬 Cinema App Challenge

![Status](https://img.shields.io/badge/status-v1.0%20released-green)
![Sprint](https://img.shields.io/badge/sprint-08-blue)
![Semana](https://img.shields.io/badge/semana-15-lightgrey)
![Tech](https://img.shields.io/badge/Robot_Framework-✓-green)
![Type](https://img.shields.io/badge/Testes_Automatizados-Fullstack-blue)

---

## Descrição Geral

Este repositório contém a implementação completa de testes (manuais e automatizados) aplicados à aplicação *Cinema App* — um sistema de gerenciamento de filmes com operações de CRUD, autenticação e reservas. O projeto foi desenvolvido como parte do **Challenge Final** da trilha de QA, demonstrando domínio sobre planejamento estratégico, execução de testes, automação e documentação técnica.

### 📊 Resumo do Projeto
- **49 Cenários Automatizados** com Robot Framework (39 API + 10 UI)
- **36 Cenários Manuais** via Postman
- **6 Módulos de Resources** com keywords reutilizáveis
- **Documentação Completa** com planos, relatórios e inovações
- **Cobertura Abrangente** de API, UI exploratória e fluxos híbridos

### 🏆 Destaques Técnicos
- **Arquitetura Modular**: Resources reutilizáveis e estrutura escalável
- **Documentação Profissional**: Planos estratégicos, mapas mentais e relatórios
- **Boas Práticas**: Workflow Git, nomenclatura padronizada e code review
- **Inovação**: Propostas de CI/CD e monitoramento automatizado
- **Rastreabilidade**: 100% de mapeamento US → AC → Cenários de Teste

---

## Índice

- [Descrição Geral](#descrição-geral)
- [Pré-requisitos](#pré-requisitos)
- [Como Executar](#como-executar)
- [Tecnologias Utilizadas](#tecnologias-utilizadas)
- [Estrutura Técnica](#estrutura-técnica)
- [Workflow de Desenvolvimento](#workflow-de-desenvolvimento)
- [Documentação e Planejamento](#documentação-e-planejamento)
- [Resultados e Relatórios](#resultados-e-relatórios)
- [Cobertura de Testes](#cobertura-de-testes)
- [Status do Projeto](#status-do-projeto)
- [Colaboração](#colaboração)
- [Créditos](#créditos)
- [Referências Externas](#referências-externas)
- [Sobre Mim](#sobre-mim)
- [Versão em Inglês](#english-version)

---

## Pré-requisitos

### Para Testes de API (Backend)
- Python 3.8+
- Robot Framework
- RequestsLibrary
- Acesso à API Cinema App

### Para Testes de UI (Frontend)
- Python 3.8+
- Robot Framework
- Browser Library (Playwright)
- Acesso à aplicação web Cinema App

## Como Executar

### Instalação
```bash
# Para testes de API
pip install robotframework
pip install robotframework-requests

# Para testes de UI
pip install robotframework-browser
rfbrowser init
```

### Configuração
1. **IMPORTANTE:** Configure credenciais antes da execução:
   - Copie `automated-tests-back/resources/variables/credentials.template`
   - Renomeie para `credentials.resource`
   - Configure com credenciais reais do ambiente de teste
2. Ajuste as URLs da API conforme necessário
3. Certifique-se de que a API Cinema App esteja rodando

⚠️ **SEGURANÇA:** Nunca commite credenciais reais no repositório

### Execução dos Testes
```bash
# Executar todos os testes de API (backend)
robot automated-tests-back/tests/

# Executar todos os testes de UI (frontend)
robot automated-tests-front/tests/

# Executar suíte específica
robot automated-tests-back/tests/auth_tests.robot

# Executar com tags específicas
robot --include api automated-tests-back/tests/

# Executar com relatório personalizado
robot --outputdir results automated-tests-back/tests/
```

### Relatórios
Após a execução, os relatórios são gerados em:
- `log.html` - Log detalhado
- `report.html` - Relatório resumido
- `output.xml` - Dados estruturados

---

## Tecnologias Utilizadas

- **Jira** para controle de issues e bugs
- **Robot Framework** para testes automatizados
- **Postman** para testes manuais
- **XMind** para mapeamento mental
- **GitHub** para versionamento
- **MongoDB Atlas** para hospedagem e controle do banco de dados
- **Swagger** para leitura técnica da APIs e documentação dos endpoints

---

## Estrutura Técnica

> O projeto abrange automação completa de testes (API e UI) usando Robot Framework, com estrutura organizada para recursos reutilizáveis e suítes de teste abrangentes para backend e frontend.

```bash
cinema-app-challenge/
├── automated-tests-back/    # Testes automatizados API (Robot Framework)
│   ├── resources/           # Keywords e variáveis reutilizáveis
│   │   ├── variables/       # Configurações e variáveis base
│   │   ├── auth.resource    # Keywords de autenticação
│   │   ├── movies.resource  # Keywords de filmes
│   │   ├── reservations.resource # Keywords de reservas
│   │   ├── sessions.resource # Keywords de sessões
│   │   ├── theaters.resource # Keywords de teatros
│   │   └── users.resource   # Keywords de usuários
│   └── tests/               # Suítes de teste automatizadas
│       ├── auth_tests.robot
│       ├── movies_tests.robot
│       ├── reservations_tests.robot
│       ├── sessions_tests.robot
│       ├── theaters_tests.robot
│       └── users_tests.robot
├── automated-tests-front/   # Testes automatizados UI (Robot Framework)
│   ├── resources/           # Keywords e variáveis UI
│   │   ├── variables/       # Configurações e variáveis UI
│   │   └── ui_keywords.resource # Keywords de interface
│   └── tests/               # Suítes de teste UI
│       ├── admin_ui_tests.robot
│       ├── auth_ui_tests.robot
│       ├── movies_ui_tests.robot
│       ├── profile_ui_tests.robot
│       └── security_ui_tests.robot
├── docs/                    # Documentação e planejamento
│   ├── doc-Back/            # Documentação backend
│   ├── doc-Front/           # Documentação frontend
│   ├── mind map/            # Mapas mentais (PNG originais + MD por fluxo)
│   └── user-stories/        # User Stories e critérios de aceitação
├── manual-tests/            # Testes manuais e coleções Postman
│   ├── Cinema App.postman_collection.json
│   ├── Cinema App.postman_environments_globals.json
│   └── README.md
├── results/                 # Resultados de execução
├── README-en.md             # Versão em inglês
└── README.md                # Documentação principal
```

---

## Workflow de Desenvolvimento

### Estrutura de Branches
- **main**: Branch principal e estável → Contém a versão final e integrada do projeto. Apenas merge via Pull Request após revisão e testes
- **develop**: Ambiente de integração contínua → Reúne as entregas das features de automação, documentação e testes

### Branches por Escopo Funcional
- **feature/automation**: Automação da API e UI com Robot Framework → Inclui criação de testes, keywords e setup (backend), interface gráfica com Selenium, mapeamento de elementos e scripts visuais (frontend)
- **feature/docs**: Documentação geral → README.md, diagramas, plano de testes, mapas mentais, rastreabilidade, matriz de risco

### Boas Práticas
- Usar nomenclatura kebab-case (ex: `feature/docs-matriz-risco`)
- Commits atômicos e mensagens com padrão: `feat:`, `test:`, `fix:`, `docs:`, `refactor:`
- Pull Requests obrigatórios para merge na main
- Code review antes da integração

---

## Documentação e Planejamento

Todos os arquivos de documentação estão disponíveis na pasta [`/docs`](./docs) deste repositório:

### Documentação Backend:
- **doc-Back/test-plan-backend.md** - Plano estratégico de testes backend
- **doc-Back/test-cases.md** - Casos de teste detalhados API
- **doc-Back/test-execution-report.md** - Relatório de execução API
- **doc-Back/test-fixes-report.md** - Relatório de correções
- **doc-Back/bug-report.md** - Bugs identificados durante testes API

### Documentação Frontend:
- **doc-Front/test-plan-ui.md** - Plano estratégico de testes UI
- **doc-Front/test-scenarios-ui.md** - Cenários de teste UI
- **doc-Front/test-execution-report-ui.md** - Relatório de execução UI
- **doc-Front/test-corrections-report-ui.md** - Relatório de correções UI
- **doc-Front/bug-report-ui.md** - Bugs identificados durante testes UI

### Documentação Geral:
- **innovation-roadmap.md** - Roadmap de inovações propostas
- **genai-prompt-evolution.md** - Evolução dos prompts GenAI
- **SECURITY.md** - Documentação de segurança

### User Stories:
- **user-stories/** - Diretório com todas as User Stories organizadas por módulo
- **acceptance-criteria-overview.md** - Visão geral dos critérios de aceitação

### Mapas Mentais:
- **Cinema-mental-map(Auth-ApiInfo-Movies).png** - Mapeamento de autenticação e filmes
- **Cinema-mental-map-(Reservations-Sessions-Setup).png** - Mapeamento de reservas e sessões
- **Cinema-mental-map-(Theaters-Users).png** - Mapeamento de teatros e usuários
- **rotas-api.md** - Documentação completa das rotas da API

### Testes Manuais:
- **manual-tests/** - Coleções Postman e guias de execução

---

## Resultados e Relatórios

Os resultados dos testes são armazenados no diretório `/results` e incluem:

- **log.html** - Log detalhado de execução com screenshots
- **report.html** - Relatório resumido com estatísticas
- **output.xml** - Dados estruturados para integração CI/CD
- **browser/** - Traces e screenshots dos testes UI

### Como Interpretar os Resultados
- ✅ **PASS** - Teste executado com sucesso
- ❌ **FAIL** - Teste falhou, verificar log para detalhes
- **Tempo de Execução** - Performance dos endpoints
- **Tags** - Categorização dos testes (api, positivo, negativo)

### Troubleshooting Comum
- **Erro 401**: Verificar token de autenticação
- **Erro 403**: Verificar permissões de usuário
- **Timeout**: Verificar conectividade com a API
- **Dados duplicados**: Limpar base de dados de teste

---

## Cobertura de Testes

### Resumo de Cobertura
- **49 Cenários Automatizados** (Robot Framework - 39 API + 10 UI)
- **36 Cenários Manuais** (Postman)
- **13 Endpoints Principais** testados
- **6 Módulos Funcionais** cobertos

### Endpoints Testados

| Módulo | Endpoint | Métodos | Autenticação | Status |
|--------|----------|---------|--------------|--------|
| **Auth** | `/auth/register` | POST | ❌ | ✅ |
| **Auth** | `/auth/login` | POST | ❌ | ✅ |
| **Auth** | `/auth/me` | GET, PUT | ✅ | ✅ |
| **Movies** | `/movies` | GET, POST | POST: ✅ | ✅ |
| **Movies** | `/movies/{id}` | GET, PUT, DELETE | PUT/DELETE: ✅ | ✅ |
| **Users** | `/users` | GET, POST | GET: ✅ | ✅ |
| **Users** | `/users/{id}` | GET, PUT, DELETE | ✅ | ✅ |
| **Theaters** | `/theaters` | GET, POST | POST: ✅ | ✅ |
| **Theaters** | `/theaters/{id}` | GET, PUT, DELETE | PUT/DELETE: ✅ | ✅ |
| **Sessions** | `/sessions` | GET, POST | POST: ✅ | ✅ |
| **Sessions** | `/sessions/{id}` | GET, PUT, DELETE | PUT/DELETE: ✅ | ✅ |
| **Reservations** | `/reservations` | GET, POST | ✅ | ✅ |
| **Reservations** | `/reservations/{id}` | GET, DELETE | ✅ | ✅ |

### Tipos de Teste Implementados
- **🟢 Testes Positivos**: Fluxos de sucesso (happy path)
- **🔴 Testes Negativos**: Validações de erro e edge cases
- **🔒 Testes de Segurança**: Autenticação e autorização
- **📊 Testes de Validação**: Integridade de dados e formatos
- **🔍 Testes Exploratórios**: Validação manual de UI e fluxos

### Cenários de Teste Cobertos
- **Autenticação**: Registro, login, perfil, tokens
- **Autorização**: Admin vs usuário comum, controle de acesso
- **CRUD Completo**: Criar, ler, atualizar, deletar
- **Validações**: Dados obrigatórios, formatos, duplicatas
- **Casos Negativos**: Dados inválidos, não autorizados
- **Integridade**: Relacionamentos entre entidades

---

## Status do Projeto

### Versão Atual: v1.0
**Entregues:**
- ✅ Planejamento estratégico completo
- ✅ 49 cenários automatizados (Robot Framework - 39 API + 10 UI)
- ✅ 36 cenários manuais (Postman)
- ✅ Documentação técnica abrangente
- ✅ Análise de cobertura e relatórios
- ✅ Roadmap de inovações

### Roadmap Futuro (v2.0)
**Planejado para desenvolvimento futuro:**
- 🔄 Expansão de cenários bad path
- 🔄 Cobertura completa de endpoints restantes
- 🔄 Refinamento da automação API
- 🔄 Mapeamento de elementos HTML
- 🔄 Implementação de automação UI
- 🔄 Pipeline CI/CD com GitHub Actions

**Nota:** Este projeto representa uma base sólida e funcional para testes de API, com documentação profissional e estrutura escalável para futuras expansões.

---

## Colaboração e Agradecimentos

### 🤝 **Colaboradores do Projeto**

Este projeto foi desenvolvido com apoio e colaboração de:

**Colegas da Trilha QA:**
- **Suporte técnico:** Colegas da turma auxiliaram na resolução de problemas com Robot Framework e configuração de ambiente
- **Code Review:** Revisão de código e boas práticas compartilhadas durante desenvolvimento
- **Brainstorming:** Discussões sobre estratégias de teste e cobertura de cenários
- **Troubleshooting:** Ajuda mútua na resolução de bugs e configurações de ambiente

**Mentoria e Orientação:**
- **Instrutores:** Orientação sobre melhores práticas de automação e estruturação de projetos
- **Comunidade:** Troca de experiências e soluções em fóruns e grupos de estudo

### 🙏 **Agradecimentos Especiais**

- **Equipe de QA:** Pela colaboração na definição de cenários críticos
- **Desenvolvedores:** Pelo suporte na compreensão das regras de negócio
- **Comunidade Robot Framework:** Pelas soluções e exemplos compartilhados

---

## Créditos

Este projeto foi desenvolvido com base na aplicação **Cinema App**, criada por Jacques Schmitz.

📎GitHub: [juniorschmitz](https://github.com/juniorschmitz)  
📎LinkedIn: [Jacques Schmitz](https://www.linkedin.com/in/jacques-schmitz-junior)

---

## Referências Externas

- [Repositório original do back-end](https://github.com/juniorschmitz/cinema-challenge-back)
- [Repositório original do front-end](https://github.com/juniorschmitz/cinema-challenge-front)

---


## English Version

The English version of this README is available in [`README-en.md`](./README-en.md).

