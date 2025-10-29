# 🐛 Bug Reports - Cinema App Backend API

## 🔖 Código/ID do Defeito: DEF-2025-001

🧾 **Título / Resumo:**
Usuário comum consegue criar filme sem validação de autorização adequada

📅 **Data / Autor:**
15/01/2025 — Criado por Sistema de Testes Automatizados

🧪 **Identificação do Objetivo de Teste e Ambiente:**
- **Módulo:** Movies API
- **Ambiente:** Desenvolvimento
- **Versão da Aplicação:** v1.0.0
- **Plataforma:** API REST
- **Endpoint:** POST /api/v1/movies
- **Sistema Operacional:** Windows 10

🧠 **Contexto do Defeito:**
- **Tipo de teste:** Testes de Autorização
- **Caso de Teste em execução:** Regular User Tries To Create
- **Atividade de teste:** Execução de testes automatizados Robot Framework
- **Técnica de teste:** Teste de controle de acesso
- **Fase do SDLC:** Validação em ambiente de desenvolvimento

📝 **Descrição do Defeito:**
Ao tentar criar um filme com usuário comum (não admin), o sistema não retorna a mensagem de erro esperada "Access denied". O teste esperava validação de autorização, mas a API não está bloqueando adequadamente usuários não autorizados.

🎯 **Resultado Esperado:**
API deve retornar erro com mensagem "Access denied" quando usuário comum tenta criar filme.

❌ **Resultado Obtido:**
Sistema não retorna a mensagem "Access denied" esperada pelo teste.

⚠️ **Severidade:** Alta — Falha de segurança crítica
⏱️ **Prioridade:** Alta — Correção imediata necessária
📌 **Status:** Aberto

---

## 🔖 Código/ID do Defeito: DEF-2025-002

🧾 **Título / Resumo:**
Usuário comum consegue deletar filme sem validação de autorização

📅 **Data / Autor:**
15/01/2025 — Criado por Sistema de Testes Automatizados

🧪 **Identificação do Objetivo de Teste e Ambiente:**
- **Módulo:** Movies API
- **Ambiente:** Desenvolvimento
- **Endpoint:** DELETE /api/v1/movies/{id}

🧠 **Contexto do Defeito:**
- **Caso de Teste:** Regular User Tries To Delete Movie
- **Técnica de teste:** Teste de controle de acesso

📝 **Descrição do Defeito:**
Usuário comum consegue deletar filmes sem a devida autorização. Sistema não retorna mensagem "Access denied" esperada.

🎯 **Resultado Esperado:**
Erro "Access denied" para usuários não autorizados.

❌ **Resultado Obtido:**
Sistema permite operação ou retorna mensagem diferente da esperada.

⚠️ **Severidade:** Alta — Falha de segurança crítica
⏱️ **Prioridade:** Alta
📌 **Status:** Aberto

---

## 🔖 Código/ID do Defeito: DEF-2025-003

🧾 **Título / Resumo:**
Validação de assentos ocupados não funciona corretamente

📅 **Data / Autor:**
15/01/2025 — Criado por Sistema de Testes Automatizados

🧪 **Identificação do Objetivo de Teste e Ambiente:**
- **Módulo:** Reservations API
- **Endpoint:** POST /api/v1/reservations

🧠 **Contexto do Defeito:**
- **Caso de Teste:** Try Reserving Occupied Seat
- **Técnica de teste:** Teste de validação de negócio

📝 **Descrição do Defeito:**
Ao tentar reservar um assento já ocupado, o sistema não retorna a mensagem de erro esperada "Seats not available". A validação de disponibilidade de assentos não está funcionando adequadamente.

🎯 **Resultado Esperado:**
Mensagem "Seats not available" quando tentar reservar assento ocupado.

❌ **Resultado Obtido:**
Sistema não retorna a mensagem de erro esperada.

⚠️ **Severidade:** Alta — Impacta regra de negócio crítica
⏱️ **Prioridade:** Alta
📌 **Status:** Aberto

---

## 🔖 Código/ID do Defeito: DEF-2025-004

🧾 **Título / Resumo:**
Endpoint de reservas não valida autenticação corretamente

📅 **Data / Autor:**
15/01/2025 — Criado por Sistema de Testes Automatizados

🧪 **Identificação do Objetivo de Teste e Ambiente:**
- **Módulo:** Reservations API
- **Endpoint:** POST /api/v1/reservations

🧠 **Contexto do Defeito:**
- **Caso de Teste:** Create Reservation Without Authentication

📝 **Descrição do Defeito:**
Teste falhou com HTTPError: 401 Client Error: Unauthorized. O endpoint está retornando 401 mas o teste esperava um comportamento diferente na validação de autenticação.

📎 **Evidências do Defeito:**
```
HTTPError: 401 Client Error: Unauthorized for url: http://localhost:5000/api/v1/reservations
```

🎯 **Resultado Esperado:**
Validação de autenticação adequada conforme especificação do teste.

❌ **Resultado Obtido:**
HTTPError 401 inesperado.

⚠️ **Severidade:** Média — Problema de validação de autenticação
⏱️ **Prioridade:** Média
📌 **Status:** Aberto

---

## 🔖 Código/ID do Defeito: DEF-2025-005

🧾 **Título / Resumo:**
Usuário comum consegue criar sessão sem autorização de admin

📅 **Data / Autor:**
15/01/2025 — Criado por Sistema de Testes Automatizados

🧪 **Identificação do Objetivo de Teste e Ambiente:**
- **Módulo:** Sessions API
- **Endpoint:** POST /api/v1/sessions

🧠 **Contexto do Defeito:**
- **Caso de Teste:** Try To Create Session With Regular User

📝 **Descrição do Defeito:**
Sistema não retorna mensagem "Access denied" quando usuário comum tenta criar sessão de cinema. Falha na validação de autorização administrativa.

🎯 **Resultado Esperado:**
Mensagem "Access denied" para usuários não admin.

❌ **Resultado Obtido:**
Sistema não retorna a mensagem de erro esperada.

⚠️ **Severidade:** Alta — Falha de controle de acesso
⏱️ **Prioridade:** Alta
📌 **Status:** Aberto

---

## 🔖 Código/ID do Defeito: DEF-2025-006

🧾 **Título / Resumo:**
Usuário comum consegue criar sessão em theaters sem autorização

📅 **Data / Autor:**
15/01/2025 — Criado por Sistema de Testes Automatizados

🧪 **Identificação do Objetivo de Teste e Ambiente:**
- **Módulo:** Theaters API
- **Endpoint:** POST /api/v1/theaters/sessions

🧠 **Contexto do Defeito:**
- **Caso de Teste:** Try To Create Session With Regular User

📝 **Descrição do Defeito:**
Falha na validação de autorização para criação de sessões em theaters. Sistema não retorna "Access denied" para usuários não autorizados.

🎯 **Resultado Esperado:**
Erro "Access denied" para usuários comuns.

❌ **Resultado Obtido:**
Sistema permite operação ou retorna mensagem diferente.

⚠️ **Severidade:** Alta — Falha de segurança
⏱️ **Prioridade:** Alta
📌 **Status:** Aberto

---

## 📊 Resumo dos Defeitos

| ID | Módulo | Severidade | Tipo | Status |
|---|---|---|---|---|
| DEF-2025-001 | Movies | Alta | Autorização | Aberto |
| DEF-2025-002 | Movies | Alta | Autorização | Aberto |
| DEF-2025-003 | Reservations | Alta | Validação | Aberto |
| DEF-2025-004 | Reservations | Média | Autenticação | Aberto |
| DEF-2025-005 | Sessions | Alta | Autorização | Aberto |
| DEF-2025-006 | Theaters | Alta | Autorização | Aberto |

## 🔗 Referências

- **Logs detalhados:** `automated-tests/log.html`
- **Relatório completo:** `automated-tests/report.html`
- **Dados estruturados:** `automated-tests/output.xml`
- **Execução:** 15/01/2025 - Robot Framework
- **Total de testes:** 39 (33 passou, 6 falharam)
