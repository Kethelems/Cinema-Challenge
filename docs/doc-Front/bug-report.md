# 🐛 Bug Reports - Cinema App Frontend UI

## 🔖 Código/ID do Defeito: DEF-UI-2025-001

🧾 **Título / Resumo:**
Página de navegação de filmes exibe mensagem de erro inesperada

📅 **Data / Autor:**
15/01/2025 — Criado por Sistema de Testes Automatizados

🧪 **Identificação do Objetivo de Teste e Ambiente:**
- **Módulo:** Movies UI
- **Ambiente:** Desenvolvimento
- **Versão da Aplicação:** v0.1.0
- **Plataforma:** Web
- **Navegador:** Chrome
- **URL:** http://localhost:5000
- **Sistema Operacional:** Windows 10

🧠 **Contexto do Defeito:**
- **Tipo de teste:** Testes de Interface de Usuário
- **Caso de Teste em execução:** User Can Browse Movies
- **Atividade de teste:** Execução de testes automatizados Robot Framework
- **Técnica de teste:** Teste funcional de navegação
- **Fase do SDLC:** Validação em ambiente de desenvolvimento

📝 **Descrição do Defeito:**
Ao navegar para a página de filmes, o sistema exibe uma mensagem de "Erro" na interface, impedindo que o usuário visualize corretamente a listagem de filmes disponíveis.

📎 **Evidências do Defeito:**
```
Page should not have contained text 'Erro'.
```

🎯 **Resultado Esperado:**
Página deve carregar normalmente sem mensagens de erro, exibindo a lista de filmes disponíveis.

❌ **Resultado Obtido:**
Página contém texto "Erro" visível para o usuário.

⚠️ **Severidade:** Alta — Impede funcionalidade principal de navegação
⏱️ **Prioridade:** Alta — Correção necessária antes do release
📌 **Status:** Aberto

---

## 🔖 Código/ID do Defeito: DEF-UI-2025-002

🧾 **Título / Resumo:**
Página de perfil do usuário não exibe conteúdo esperado após login

📅 **Data / Autor:**
15/01/2025 — Criado por Sistema de Testes Automatizados

🧪 **Identificação do Objetivo de Teste e Ambiente:**
- **Módulo:** User Profile UI
- **Ambiente:** Desenvolvimento
- **Plataforma:** Web
- **URL:** http://localhost:5000/profile

🧠 **Contexto do Defeito:**
- **Caso de Teste em execução:** User Can Access Profile After Login
- **Técnica de teste:** Teste de acesso pós-autenticação

📝 **Descrição do Defeito:**
Após realizar login com sucesso, ao acessar a página de perfil do usuário, o conteúdo esperado não é exibido. O teste não consegue localizar o texto identificador da funcionalidade.

📎 **Evidências do Defeito:**
```
Page should have contained text 'User Can Access Profile After Login' but did not.
```

🎯 **Resultado Esperado:**
Página de perfil deve carregar com informações do usuário logado e elementos identificadores corretos.

❌ **Resultado Obtido:**
Página não contém o texto esperado para validação da funcionalidade.

⚠️ **Severidade:** Média — Funcionalidade de perfil comprometida
⏱️ **Prioridade:** Média
📌 **Status:** Aberto

---

## 🔖 Código/ID do Defeito: DEF-UI-2025-003

🧾 **Título / Resumo:**
Painel administrativo retorna erro 404 ao tentar gerenciar filmes

📅 **Data / Autor:**
15/01/2025 — Criado por Sistema de Testes Automatizados

🧪 **Identificação do Objetivo de Teste e Ambiente:**
- **Módulo:** Admin Panel UI
- **Ambiente:** Desenvolvimento
- **URL:** http://localhost:5000/admin

🧠 **Contexto do Defeito:**
- **Caso de Teste em execução:** Admin Can Manage Movies
- **Técnica de teste:** Teste de funcionalidade administrativa

📝 **Descrição do Defeito:**
Usuário administrador consegue acessar o painel administrativo, porém ao tentar gerenciar filmes, o sistema retorna erro 404, indicando que a página ou recurso não foi encontrado.

📎 **Evidências do Defeito:**
```
Page should not have contained text '404'.
```

🎯 **Resultado Esperado:**
Administrador deve conseguir acessar e gerenciar filmes sem erros 404.

❌ **Resultado Obtido:**
Página exibe erro "404" ao tentar acessar funcionalidade de gerenciamento de filmes.

⚠️ **Severidade:** Alta — Funcionalidade administrativa crítica indisponível
⏱️ **Prioridade:** Alta
📌 **Status:** Aberto

---

## 🔖 Código/ID do Defeito: DEF-UI-2025-004

🧾 **Título / Resumo:**
Controle de acesso falha: usuário comum acessa área administrativa

📅 **Data / Autor:**
15/01/2025 — Criado por Sistema de Testes Automatizados

🧪 **Identificação do Objetivo de Teste e Ambiente:**
- **Módulo:** Security/Authorization UI
- **Ambiente:** Desenvolvimento
- **URL:** http://localhost:5000/admin

🧠 **Contexto do Defeito:**
- **Caso de Teste em execução:** User Cannot Access Admin Without Permission
- **Técnica de teste:** Teste de controle de acesso e segurança

📝 **Descrição do Defeito:**
Usuário comum (sem privilégios administrativos) consegue acessar a URL do painel administrativo (/admin), quando deveria ser redirecionado ou bloqueado. Falha crítica no controle de acesso.

📎 **Evidências do Defeito:**
```
'http://localhost:5000/admin' contains '/admin'
```

🎯 **Resultado Esperado:**
Usuário comum deve ser impedido de acessar /admin, sendo redirecionado para página de erro ou login.

❌ **Resultado Obtido:**
URL permanece em /admin, indicando que o acesso não foi bloqueado adequadamente.

⚠️ **Severidade:** Crítica — Falha de segurança grave
⏱️ **Prioridade:** Crítica — Correção imediata obrigatória
📌 **Status:** Aberto

---

## 📊 Resumo dos Defeitos Frontend

| ID | Módulo | Severidade | Tipo | Status |
|---|---|---|---|---|
| DEF-UI-2025-001 | Movies UI | Alta | Navegação | Aberto |
| DEF-UI-2025-002 | Profile UI | Média | Conteúdo | Aberto |
| DEF-UI-2025-003 | Admin UI | Alta | Funcionalidade | Aberto |
| DEF-UI-2025-004 | Security UI | Crítica | Autorização | Aberto |

## 🔗 Referências

- **Logs detalhados:** `tests/log.html`
- **Relatório completo:** `tests/report.html`
- **Dados estruturados:** `tests/output.xml`
- **Execução:** 15/01/2025 - Robot Framework
- **Total de testes:** 10 (6 passou, 4 falharam)
- **URL Base:** http://localhost:5000

## 🚨 Impacto nos Usuários

### 🔴 **Crítico:**
- **DEF-UI-2025-004**: Usuários comuns podem acessar área administrativa

### 🟠 **Alto:**
- **DEF-UI-2025-001**: Navegação de filmes comprometida
- **DEF-UI-2025-003**: Administradores não conseguem gerenciar filmes

### 🟡 **Médio:**
- **DEF-UI-2025-002**: Perfil do usuário não funciona adequadamente

## 📋 Recomendações

1. **Priorizar correção de segurança** (DEF-UI-2025-004)
2. **Verificar integração com API** para erros de navegação
3. **Revisar rotas administrativas** e tratamento de erros 404
4. **Implementar testes de regressão** para controle de acesso
