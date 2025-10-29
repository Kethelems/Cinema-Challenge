# Cinema App - Cenários de Teste UI

Este documento contém cenários de teste para a interface do usuário da aplicação Cinema App.

## 📋 Tipos de Teste Disponíveis

- **🤖 Testes Automatizados:** Robot Framework (ui_tests.robot)
- **👤 Testes Manuais:** Documentados neste arquivo
- **📊 Relatórios:** Pasta results/ com screenshots e logs

---

## 🔐 Testes de Autenticação UI

### CT-UI-001 – Registrar novo usuário via interface
**Prioridade:** 🔴 Alta  
**Tags:** @ui @registro @positivo @regressao  
**Isolamento de Dados:** Email com timestamp deve ser usado para evitar duplicação

**Pré-condição:**
- Frontend rodando em http://localhost:5000
- API backend funcionando
- Navegador Chrome disponível

**Dados de Teste:**
```
Nome: Kethelem QA
Email: kethelem_qa_<timestamp>@example.com
Senha: password123
Confirmar Senha: password123
```

**Passos Detalhados:**
1. Abrir navegador Chrome
2. Navegar para http://localhost:5000/register
3. Aguardar carregamento completo da página
4. Preencher campo "Nome" com dados de teste
5. Preencher campo "Email" com email único
6. Preencher campo "Senha"
7. Preencher campo "Confirmar Senha"
8. Clicar no botão "Cadastrar"

**Resultado Esperado:**
- Redirecionamento para página inicial ou dashboard
- Usuário logado automaticamente
- Mensagem de sucesso exibida

**Pós-condição:**
- Usuário criado no banco de dados
- Sessão ativa no navegador

---

### CT-UI-002 – Login com credenciais válidas
**Prioridade:** 🔴 Crítica  
**Tags:** @ui @login @autenticacao @positivo @regressao  
**Isolamento de Dados:** Usuário deve existir previamente

**Pré-condição:**
- Usuário registrado: testuser@example.com / password123
- Frontend acessível

**Dados de Teste:**
```
Email: testuser@example.com
Senha: password123
```

**Passos Detalhados:**
1. Navegar para http://localhost:5000/login
2. Aguardar carregamento do formulário
3. Inserir email nos dados de teste
4. Inserir senha nos dados de teste
5. Clicar no botão "Entrar"

**Resultado Esperado:**
- Redirecionamento para página inicial
- Interface mostra usuário logado
- Menu de usuário disponível

**Pós-condição:**
- Token armazenado no localStorage
- Sessão ativa

---
### CT-UI-003 – Login de administrador
**Prioridade:** 🔴 Crítica  
**Tags:** @ui @admin @autenticacao @positivo  
**Isolamento de Dados:** Admin deve existir no sistema

**Pré-condição:**
- Usuário admin: admintest@example.com / admin123

**Dados de Teste:**
```
Email: admintest@example.com
Senha: admin123
```

**Passos Detalhados:**
1. Navegar para http://localhost:5000/login
2. Inserir credenciais de admin
3. Clicar em "Entrar"
4. Verificar acesso a funcionalidades administrativas

**Resultado Esperado:**
- Login bem-sucedido
- Menu administrativo visível
- Acesso a /admin permitido

---

### CT-UI-004 – Tentativa de login com credenciais inválidas
**Prioridade:** 🔴 Crítica  
**Tags:** @ui @login @validacao @negativo  
**Isolamento de Dados:** Não aplicável

**Pré-condição:**
- Frontend acessível

**Dados de Teste:**
```
Email: usuario@inexistente.com
Senha: senhaerrada123
```

**Passos Detalhados:**
1. Navegar para http://localhost:5000/login
2. Inserir credenciais inválidas
3. Clicar no botão "Entrar"
4. Verificar mensagem de erro

**Resultado Esperado:**
- Permanece na página de login
- Mensagem de erro exibida
- Campos do formulário limpos ou destacados

**Pós-condição:**
- Nenhuma sessão criada
- Usuário permanece não autenticado

---

## 🎬 Testes de Navegação e Filmes

### CT-UI-005 – Navegar e visualizar lista de filmes
**Prioridade:** 🔴 Alta  
**Tags:** @ui @filmes @navegacao @positivo  
**Isolamento de Dados:** Filmes devem estar cadastrados no sistema

**Pré-condição:**
- Frontend acessível
- Filmes disponíveis no sistema

**Passos Detalhados:**
1. Acessar página inicial http://localhost:5000
2. Localizar seção de filmes ou menu "Filmes"
3. Clicar para navegar para lista de filmes
4. Verificar carregamento da página
5. Verificar exibição dos filmes

**Resultado Esperado:**
- Lista de filmes carregada corretamente
- Cards de filmes com informações básicas
- Imagens dos pôsteres exibidas
- Layout responsivo funcionando

**Pós-condição:**
- Nenhuma mudança de estado

---

### CT-UI-006 – Visualizar detalhes de um filme
**Prioridade:** 🔴 Alta  
**Tags:** @ui @filmes @detalhes @positivo  
**Isolamento de Dados:** Filme específico deve existir

**Pré-condição:**
- Lista de filmes acessível
- Filme com dados completos disponível

**Passos Detalhados:**
1. Navegar para lista de filmes
2. Clicar em um filme específico
3. Aguardar carregamento da página de detalhes
4. Verificar informações exibidas

**Resultado Esperado:**
- Página de detalhes carregada
- Informações completas do filme (título, sinopse, diretor, etc.)
- Pôster do filme exibido
- Horários de sessões disponíveis (se houver)

**Pós-condição:**
- Nenhuma mudança de estado

---

## 👤 Testes de Perfil do Usuário

### CT-UI-007 – Acessar perfil após login
**Prioridade:** 🟡 Média  
**Tags:** @ui @perfil @autenticado @positivo  
**Isolamento de Dados:** Usuário deve estar logado

**Pré-condição:**
- Usuário autenticado no sistema

**Dados de Teste:**
Usuário logado: testuser@example.com

**Passos Detalhados:**
1. Fazer login no sistema (CT-UI-002)
2. Localizar link/botão "Perfil" no menu
3. Clicar para acessar página de perfil
4. Verificar informações exibidas

**Resultado Esperado:**
- Página de perfil carregada
- Dados do usuário exibidos (nome, email)
- Opções de edição disponíveis
- Interface organizada e clara

**Pós-condição:**
- Usuário permanece logado

---

### CT-UI-008 – Editar informações do perfil
**Prioridade:** 🟡 Média  
**Tags:** @ui @perfil @edicao @positivo  
**Isolamento de Dados:** Alteração permanente, considerar reset

**Pré-condição:**
- Usuário logado e na página de perfil

**Dados de Teste:**
```
Nome Atual: Test User
Nome Novo: Kethelem QA Atualizada
```

**Passos Detalhados:**
1. Acessar página de perfil
2. Localizar campo "Nome" editável
3. Alterar nome para novo valor
4. Clicar em "Salvar" ou "Atualizar"
5. Verificar confirmação

**Resultado Esperado:**
- Dados atualizados com sucesso
- Mensagem de confirmação exibida
- Nome atualizado refletido na interface

**Pós-condição:**
- Dados alterados no banco de dados

---

## 🔒 Testes de Segurança e Autorização

### CT-UI-009 – Usuário comum tenta acessar área admin
**Prioridade:** 🔴 Crítica  
**Tags:** @ui @seguranca @autorizacao @negativo  
**Isolamento de Dados:** Usuário comum deve existir

**Pré-condição:**
- Usuário comum logado (não admin)

**Dados de Teste:**
```
Usuário: testuser@example.com (role: user)
URL: http://localhost:5000/admin
```

**Passos Detalhados:**
1. Fazer login como usuário comum
2. Tentar navegar diretamente para /admin
3. Verificar comportamento do sistema

**Resultado Esperado:**
- Acesso negado (403 Forbidden)
- Redirecionamento para página inicial
- Mensagem de erro apropriada

**Pós-condição:**
- Usuário permanece na área permitida

---

### CT-UI-010 – Acesso sem autenticação a páginas protegidas
**Prioridade:** 🔴 Crítica  
**Tags:** @ui @seguranca @autenticacao @negativo  
**Isolamento de Dados:** Não aplicável

**Pré-condição:**
- Nenhum usuário logado
- Sessão limpa

**Passos Detalhados:**
1. Limpar cookies/localStorage do navegador
2. Tentar acessar http://localhost:5000/profile
3. Tentar acessar http://localhost:5000/admin
4. Tentar acessar http://localhost:5000/reservations

**Resultado Esperado:**
- Redirecionamento para página de login
- Páginas protegidas inacessíveis
- Mensagem informativa sobre necessidade de login

**Pós-condição:**
- Usuário direcionado para autenticação

---

## 🎫 Testes Administrativos

### CT-UI-011 – Admin acessa painel administrativo
**Prioridade:** 🔴 Alta  
**Tags:** @ui @admin @painel @positivo  
**Isolamento de Dados:** Admin deve existir

**Pré-condição:**
- Usuário admin autenticado

**Dados de Teste:**
Admin: admintest@example.com

**Passos Detalhados:**
1. Fazer login como admin (CT-UI-003)
2. Navegar para http://localhost:5000/admin
3. Verificar carregamento do painel
4. Verificar funcionalidades disponíveis

**Resultado Esperado:**
- Painel administrativo carregado
- Menu de opções administrativas visível
- Acesso a gestão de filmes, usuários, sessões

**Pós-condição:**
- Admin permanece autenticado

---

### CT-UI-012 – Admin tenta gerenciar filmes
**Prioridade:** 🔴 Alta  
**Tags:** @ui @admin @filmes @gestao  
**Isolamento de Dados:** Admin logado previamente

**Pré-condição:**
- Admin autenticado e no painel administrativo

**Passos Detalhados:**
1. No painel admin, localizar seção "Filmes"
2. Clicar para acessar gestão de filmes
3. Verificar interface de CRUD
4. Tentar acessar funcionalidades básicas

**Resultado Esperado:**
- Página de gestão de filmes carregada
- Lista de filmes existentes
- Botões para criar/editar/excluir funcionais

**Pós-condição:**
- Interface administrativa funcional

---

## 🚪 Testes de Logout

### CT-UI-013 – Realizar logout do sistema
**Prioridade:** 🔴 Alta  
**Tags:** @ui @logout @autenticacao @positivo  
**Isolamento de Dados:** Usuário deve estar logado

**Pré-condição:**
- Usuário autenticado no sistema

**Passos Detalhados:**
1. Localizar botão/link "Sair" ou "Logout" no menu
2. Clicar no botão de logout
3. Confirmar ação (se solicitado)
4. Verificar redirecionamento

**Resultado Esperado:**
- Sessão encerrada com sucesso
- Redirecionamento para página inicial
- Token removido do localStorage
- Menu de usuário não visível

**Pós-condição:**
- Usuário deslogado do sistema
- Sessão limpa

---

## 📝 Notas de Execução

### Legenda de Prioridade:
- 🔴 **Crítica/Alta:** Deve ser executada em todo ciclo de teste
- 🟡 **Média:** Importante mas pode ser pulada em releases de emergência
- 🟢 **Baixa:** Bom ter, executar quando o tempo permitir

### Ambiente de Teste:
- **Frontend:** http://localhost:5000
- **Backend API:** http://localhost:5000
- **Navegador:** Chrome (versão mais recente)
- **Resolução:** 1920x1080 (desktop)

### Gerenciamento de Dados:
- Usar timestamps para geração de dados únicos
- Limpar dados de teste após execução quando possível
- Manter banco de dados de teste separado para isolamentoocalizar botão/link de logout no menu
2. Clicar em "Sair" ou "Logout"
3. Confirmar ação (se solicitado)
4. Verificar redirecionamento

**Resultado Esperado:**
- Sessão encerrada
- Redirecionamento para página inicial
- Token removido do localStorage
- Menu de usuário não visível

**Pós-condição:**
- Usuário deslogado
- Páginas protegidas inacessíveis

---

## 🌐 Testes de Navegação Geral

### CT-UI-014 – Navegação responsiva
**Prioridade:** 🟡 Média  
**Tags:** @ui @responsivo @layout @positivo  
**Isolamento de Dados:** Não aplicável

**Pré-condição:**
- Frontend acessível

**Passos Detalhados:**
1. Acessar aplicação em resolução desktop (1920x1080)
2. Verificar layout e elementos
3. Redimensionar para tablet (768x1024)
4. Redimensionar para mobile (375x667)
5. Verificar adaptação dos elementos

**Resultado Esperado:**
- Layout se adapta corretamente
- Elementos permanecem funcionais
- Menu responsivo funciona
- Conteúdo legível em todas as resoluções

**Pós-condição:**
- Nenhuma mudança de estado

---

### CT-UI-015 – Tratamento de páginas inexistentes
**Prioridade:** 🟡 Média  
**Tags:** @ui @erro @navegacao @negativo  
**Isolamento de Dados:** Não aplicável

**Pré-condição:**
- Frontend acessível

**Passos Detalhados:**
1. Navegar para URL inexistente: http://localhost:5000/pagina-que-nao-existe
2. Verificar comportamento da aplicação
3. Tentar navegar de volta

**Resultado Esperado:**
- Página 404 ou redirecionamento para home
- Mensagem informativa sobre erro
- Possibilidade de retornar à navegação normal

**Pós-condição:**
- Aplicação permanece funcional

---

## 🔧 Testes de Tratamento de Erros

### CT-UI-016 – Comportamento com API indisponível
**Prioridade:** 🟡 Média  
**Tags:** @ui @erro @rede @negativo  
**Isolamento de Dados:** Simular falha de API

**Pré-condição:**
- Frontend carregado
- API temporariamente indisponível

**Passos Detalhados:**
1. Carregar aplicação normalmente
2. Parar o servidor da API (simular falha)
3. Tentar realizar login
4. Tentar navegar para páginas que dependem da API
5. Verificar mensagens de erro

**Resultado Esperado:**
- Mensagens de erro amigáveis
- Aplicação não trava completamente
- Possibilidade de retry quando API retorna
- Loading states apropriados

**Pós-condição:**
- Aplicação recupera quando API volta

---

## Notas de Execução de Testes UI

### Legenda de Prioridade:
- 🔴 **Crítica/Alta:** Deve ser executada em todo ciclo de teste
- 🟡 **Média:** Importante mas pode ser pulada em releases de emergência
- 🟢 **Baixa:** Bom ter, executar quando o tempo permitir

### Uso de Tags:
- `@ui`: Todos os testes de interface
- `@positivo`: Cenários de caminho feliz
- `@negativo`: Cenários de tratamento de erro
- `@admin`: Testes que requerem privilégios de admin
- `@seguranca`: Testes focados em segurança
- `@regressao`: Testes para suíte de regressão

### Ambiente de Teste:
- **Frontend:** http://localhost:5000
- **Backend API:** http://localhost:5000
- **Navegador:** Chrome (versão mais recente)
- **Resolução:** 1920x1080 (desktop)

### Gerenciamento de Dados:
- Usar timestamps para geração de dados únicos
- Limpar dados de teste após execução quando possível
- Manter banco de dados de teste separado para isolamento
- Documentar dependências de dados entre casos de teste

### Critérios de Aceitação:
- Interface responsiva e funcional
- Tempos de carregamento aceitáveis (< 3 segundos)
- Mensagens de erro claras e úteis
- Navegação intuitiva e consistente
- Compatibilidade com navegadores principais
