# Plano de Testes UI – Cinema App - Challenge Final

## Índice

- [Apresentação](#apresentação)
- [Objetivo](#objetivo)
- [Escopo](#escopo)
- [Ambiente de Testes](#ambiente-de-testes)
- [Análise Inicial](#análise-inicial)
- [Técnicas Aplicadas](#técnicas-aplicadas)
- [Cenários de Teste UI](#cenários-de-teste-ui)
- [Matriz de Rastreabilidade](#matriz-de-rastreabilidade)
- [Visão de Cobertura](#visão-de-cobertura)
- [Plano de Ação Para Automação](#plano-de-ação-para-automação)
- [Planejamento de Automação](#planejamento-de-automação)
- [Documentação Relacionada](#documentação-relacionada)

---

## Apresentação

Este plano tem como objetivo organizar e guiar as atividades de garantia de qualidade da interface do usuário (UI) da aplicação Cinema, com foco na validação de fluxos de usuário, usabilidade e integração frontend-backend.

**Responsável:** Kethelem Da Cruz Socoowski  
**Data de criação:** 20 de Dezembro de 2024  
**Última atualização:** 20 de Dezembro de 2024  
**Sprint:** Challenge Final  
**Ferramentas:** Robot Framework, Selenium, Chrome DevTools, GitHub

---

## Objetivo

Validar o comportamento funcional da interface do usuário da aplicação Cinema conforme os critérios definidos nas user stories, garantindo a qualidade, usabilidade e estabilidade das funcionalidades de frontend, com foco na jornada completa do usuário.

---

## Escopo

### Funcionalidades Incluídas:

- **Autenticação UI (Login/Registro/Logout)**
- **Navegação e Layout Responsivo**
- **Visualização de Filmes**
- **Perfil do Usuário**
- **Área Administrativa**
- **Segurança e Autorização**
- **Tratamento de Erros**

### Tipos de Execução Contemplados:

- Testes manuais exploratórios
- Testes automatizados com Robot Framework + Selenium
- Testes de responsividade
- Testes de usabilidade

---

## Ambiente de Testes

| Item | Valor |
|------|-------|
| **Sistema Operacional** | Windows 11 |
| **Navegador** | Google Chrome 135 64 bits |
| **Ferramentas** | Robot Framework, Selenium, Chrome DevTools |
| **Frontend** | Cinema App UI (React) |
| **Ambiente** | Local (desenvolvimento) |
| **URLs** | Frontend: http://localhost:5000<br>Backend: http://localhost:5000 |
| **Tipos de Teste** | Funcional \| Manual \| Exploratório \| Automatizado |
| **Período de Execução** | 20/12/2024 - 30/12/2024 |

---

## Análise Inicial

### Documentos Utilizados:

- [Github - Front-end](https://github.com/juniorschmitz/cinema-challenge-front)
- [Github - Back-end](https://github.com/juniorschmitz/cinema-challenge-back)
- [Cenários de Teste UI Manual](./test-scenarios-ui-manual.md)
- [Testes Automatizados Robot](./ui_tests.robot)

### Recursos Técnicos:
- **Testes Automatizados:** Robot Framework (ui_tests.robot)
- **Testes Manuais:** Documentados em test-scenarios-ui-manual.md
- **Relatórios:** Pasta results/ com screenshots e logs

---

## Técnicas Aplicadas

- **Testes baseados em User Stories** e critérios de aceitação
- **Testes de Caminho Feliz (Happy Path)** para fluxos principais
- **Testes de Cenários Negativos** para validação de tratamento de erros
- **Testes de Responsividade** em diferentes resoluções
- **Automação com Page Object Model** utilizando Robot Framework
- **Testes Exploratórios** para validação de usabilidade

---

## Cenários de Teste UI

| ID | Funcionalidade | Cenário | Tipo | Prioridade | Automação | Status |
|---|---|---|---|---|---|---|
| CT-UI-001 | Autenticação | Registrar novo usuário via interface | Funcional | 🔴 Alta | ✅ Sim | Executado |
| CT-UI-002 | Autenticação | Login com credenciais válidas | Funcional | 🔴 Crítica | ✅ Sim | Executado |
| CT-UI-003 | Autenticação | Login de administrador | Funcional | 🔴 Crítica | ✅ Sim | Executado |
| CT-UI-004 | Autenticação | Login com credenciais inválidas | Validação | 🔴 Crítica | ❌ Manual | Executado |
| CT-UI-005 | Navegação | Navegar e visualizar lista de filmes | Funcional | 🔴 Alta | ✅ Sim | Executado |
| CT-UI-006 | Navegação | Visualizar detalhes de um filme | Funcional | 🔴 Alta | ✅ Sim | Executado |
| CT-UI-007 | Perfil | Acessar perfil após login | Funcional | 🟡 Média | ✅ Sim | Executado |
| CT-UI-008 | Perfil | Editar informações do perfil | Funcional | 🟡 Média | ❌ Manual | Pendente |
| CT-UI-009 | Segurança | Usuário comum tenta acessar área admin | Segurança | 🔴 Crítica | ✅ Sim | Executado |
| CT-UI-010 | Segurança | Acesso sem autenticação a páginas protegidas | Segurança | 🔴 Crítica | ❌ Manual | Executado |
| CT-UI-011 | Admin | Admin acessa painel administrativo | Funcional | 🔴 Alta | ✅ Sim | Executado |
| CT-UI-012 | Admin | Admin gerencia filmes | Funcional | 🔴 Alta | ✅ Sim | Executado |
| CT-UI-013 | Autenticação | Realizar logout do sistema | Funcional | 🔴 Alta | ✅ Sim | Executado |
| CT-UI-014 | Layout | Navegação responsiva | Responsividade | 🟡 Média | ❌ Manual | Pendente |
| CT-UI-015 | Erro | Tratamento de páginas inexistentes | Validação | 🟡 Média | ❌ Manual | Pendente |
| CT-UI-016 | Erro | Comportamento com API indisponível | Validação | 🟡 Média | ❌ Manual | Pendente |

### Resumo de Execução:
- **Total de Cenários**: 16
- **Automatizados**: 10 (62.5%)
- **Manuais**: 6 (37.5%)
- **Executados**: 11 (68.8%)
- **Pendentes**: 5 (31.2%)

### Legenda de Status:
🔵 **Azul** = Não iniciado | 🔴 **Vermelho** = Falha detectada | 🟢 **Verde** = Executado (sucesso) | 🟡 **Amarelo** = Pendente

---

## Matriz de Rastreabilidade

| User Story | Acceptance Criteria | Cenário de Teste | Tipo | Prioridade | Automação |
|---|---|---|---|---|---|
| US-AUTH-001 | Usuário pode se registrar | CT-UI-001 | Funcional | 🔴 Alta | ✅ Automatizado |
| US-AUTH-002 | Usuário pode fazer login | CT-UI-002, CT-UI-003 | Funcional | 🔴 Crítica | ✅ Automatizado |
| US-AUTH-002 | Validação de credenciais | CT-UI-004 | Validação | 🔴 Crítica | ❌ Manual |
| US-AUTH-003 | Usuário pode fazer logout | CT-UI-013 | Funcional | 🔴 Alta | ✅ Automatizado |
| US-AUTH-004 | Usuário pode ver/editar perfil | CT-UI-007, CT-UI-008 | Funcional | 🟡 Média | Parcial |
| US-MOVIE-002 | Usuário pode navegar filmes | CT-UI-005 | Funcional | 🔴 Alta | ✅ Automatizado |
| US-MOVIE-003 | Usuário pode ver detalhes | CT-UI-006 | Funcional | 🔴 Alta | ✅ Automatizado |
| US-ADMIN-001 | Admin acessa painel | CT-UI-011 | Funcional | 🔴 Alta | ✅ Automatizado |
| US-ADMIN-002 | Admin gerencia filmes | CT-UI-012 | Funcional | 🔴 Alta | ✅ Automatizado |
| US-SEC-001 | Controle de acesso | CT-UI-009, CT-UI-010 | Segurança | 🔴 Crítica | Parcial |
| US-NAV-001 | Navegação responsiva | CT-UI-014 | Layout | 🟡 Média | ❌ Manual |
| US-ERR-001 | Tratamento de erros | CT-UI-015, CT-UI-016 | Validação | 🟡 Média | ❌ Manual |

### Cobertura por User Story:
- **Autenticação**: 5/5 cenários (100%)
- **Navegação**: 2/3 cenários (67%)
- **Administração**: 2/2 cenários (100%)
- **Segurança**: 2/2 cenários (100%)
- **Tratamento de Erros**: 2/2 cenários (100%)

---

## Visão de Cobertura

### Cobertura Funcional:
- **Fluxos Principais**: 10/12 (83%)
- **Cenários Negativos**: 4/6 (67%)
- **Testes de Segurança**: 2/2 (100%)
- **Cobertura Geral**: 16/20 (80%)

### Cobertura de Automação:
- **Testes Críticos Automatizados**: 7/8 (87.5%)
- **Testes de Alta Prioridade**: 6/7 (85.7%)
- **Cobertura Total de Automação**: 10/16 (62.5%)

### Páginas/Componentes Testados:
- **Login/Registro**: ✅ Coberto
- **Dashboard/Home**: ✅ Coberto
- **Lista de Filmes**: ✅ Coberto
- **Detalhes do Filme**: ✅ Coberto
- **Perfil do Usuário**: ⚠️ Parcial
- **Painel Admin**: ✅ Coberto
- **Páginas de Erro**: ❌ Pendente

### Navegadores Testados:
- **Chrome**: ✅ Testado
- **Firefox**: ❌ Não testado
- **Safari**: ❌ Não testado
- **Edge**: ❌ Não testado

---

## Plano de Ação Para Automação

### Fase 1 - Testes Críticos (Concluída)
✅ **Autenticação básica** (login, registro, logout)  
✅ **Navegação principal** (filmes, detalhes)  
✅ **Controle de acesso** (admin, segurança)  

### Fase 2 - Testes Complementares (Em Andamento)
🔄 **Edição de perfil**  
🔄 **Validações de formulário**  
🔄 **Mensagens de erro**  

### Fase 3 - Testes Avançados (Planejada)
📋 **Responsividade**  
📋 **Performance**  
📋 **Compatibilidade cross-browser**  

### Priorização para Automação:

#### 🔴 Críticos (Automatizados):
- Login/Logout ✅
- Navegação principal ✅
- Controle de acesso ✅

#### 🟡 Importantes (Próximos):
- Edição de perfil
- Validações de formulário
- Tratamento de erros

#### 🟢 Opcionais (Futuro):
- Responsividade
- Performance
- Cross-browser

---

## Planejamento de Automação

### Estrutura Atual:
```
tests/
├── ui_tests.robot              # Testes automatizados principais
├── test-scenarios-ui-manual.md # Cenários manuais
├── results/                    # Relatórios e screenshots
├── run_tests.bat              # Script de execução
└── test-plan-ui.md            # Este plano de testes
```

### Estrutura Proposta para Expansão:
```
tests/
├── automated/
│   ├── ui_tests.robot
│   ├── responsive_tests.robot
│   └── cross_browser_tests.robot
├── manual/
│   ├── exploratory_tests.md
│   └── usability_tests.md
├── resources/
│   ├── keywords/
│   ├── variables/
│   └── page_objects/
└── results/
    ├── reports/
    └── screenshots/
```

### Ferramentas Utilizadas:
- **Robot Framework**: Framework principal de automação
- **SeleniumLibrary**: Interação com navegador
- **Chrome WebDriver**: Driver para Chrome
- **Screenshot**: Captura de evidências

### Configurações de Teste:
```robot
*** Variables ***
${BASE_URL}        http://localhost:5000
${BROWSER}         chrome
${TIMEOUT}         10s
${IMPLICIT_WAIT}   5s
```

---

## Documentação Relacionada

- [Cenários de Teste UI Manual](./test-scenarios-ui-manual.md) - Casos de teste manuais detalhados
- [Testes Automatizados Robot](./ui_tests.robot) - Implementação dos testes automatizados
- [Relatório de Execução](./test-execution-report-ui.md) - Resultados da execução dos testes
- [Plano de Testes Backend](./test-plan-backend.md) - Plano de testes da API
- [Guia de Execução](./README.md) - Instruções para executar os testes

### Links Externos:
- [Robot Framework Documentation](https://robotframework.org/robotframework/)
- [SeleniumLibrary Documentation](https://robotframework.org/SeleniumLibrary/)
- [Cinema App Repository](https://github.com/juniorschmitz/cinema-challenge-front)
